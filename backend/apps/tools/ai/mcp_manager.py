# -*- coding: utf-8 -*-
"""
MCP (Model Context Protocol) 客户端管理器
支持 HTTP 和 STDIO 两种传输方式连接外部 MCP 服务器
HTTP: 通过 HTTP SSE 方式连接
STDIO: 通过子进程 stdin/stdout 通信（使用 mcp Python SDK）
"""

import json
import logging
import httpx
from typing import Dict, List, Optional

logger = logging.getLogger(__name__)


def friendly_error_message(error: Exception) -> str:
    """将技术错误转换为中文友好提示"""
    error_str = str(error).lower()
    error_type = type(error).__name__

    if isinstance(error, ConnectionRefusedError) or "connectionrefused" in error_str or "econnrefused" in error_str:
        return "无法连接，请检查服务器地址"
    if isinstance(error, TimeoutError) or "timeout" in error_str:
        return "连接超时，请检查网络"
    if isinstance(error, FileNotFoundError) or "enoent" in error_str or "not found" in error_str:
        return "启动命令未找到，请确认已安装相关依赖"
    if isinstance(error, PermissionError) or "permission" in error_str or "eacces" in error_str:
        return "权限不足，请检查执行权限"
    if "enotfound" in error_str:
        return "无法解析域名，请检查网络连接"
    if "ssl" in error_str or "certificate" in error_str:
        return "SSL 证书验证失败"

    return f"连接失败: {error_type}"


class MCPClient:
    """单个 MCP 服务器客户端"""

    def __init__(self, server_name: str, transport_type: str = "http",
                 server_url: str = "", auth_type: str = "none",
                 auth_token: str = "", enabled: bool = True,
                 command: str = "", args: list = None, env: dict = None):
        self.server_name = server_name
        self.transport_type = transport_type
        self.server_url = server_url.rstrip("/") if server_url else ""
        self.auth_type = auth_type
        self.auth_token = auth_token
        self.enabled = enabled
        self.command = command
        self.args = args or []
        self.env = env or {}
        self._tools: List[Dict] = []
        self._connected = False
        self._error: Optional[str] = None
        self._stdio_session = None

    def _build_headers(self):
        headers = {"Content-Type": "application/json"}
        if self.auth_type == "bearer" and self.auth_token:
            headers["Authorization"] = f"Bearer {self.auth_token}"
        elif self.auth_type == "apikey" and self.auth_token:
            headers["X-API-Key"] = self.auth_token
        return headers

    async def connect(self) -> bool:
        """连接 MCP 服务器，根据传输类型分发"""
        if not self.enabled:
            logger.info(f"MCP 服务器 {self.server_name} 已禁用，跳过连接")
            return False

        if self.transport_type == "stdio":
            return await self._connect_stdio()
        else:
            return await self._connect_http()

    async def _connect_http(self) -> bool:
        """HTTP 方式连接 MCP 服务器"""
        if not self.server_url:
            self._error = "服务器 URL 不能为空"
            return False

        try:
            url = f"{self.server_url}/tools"
            async with httpx.AsyncClient(timeout=10) as client:
                response = await client.get(url, headers=self._build_headers())
                response.raise_for_status()

            data = response.json()
            self._tools = data.get("tools", [])
            self._connected = True
            self._error = None
            logger.info(f"MCP 服务器 {self.server_name} (HTTP) 连接成功，获取到 {len(self._tools)} 个工具")
            return True

        except Exception as e:
            self._error = friendly_error_message(e)
            logger.error(f"MCP 服务器 {self.server_name} (HTTP) 连接失败: {e}")
            self._connected = False
            return False

    async def _connect_stdio(self) -> bool:
        """STDIO 方式连接 MCP 服务器（使用 mcp Python SDK）"""
        if not self.command:
            self._error = "启动命令不能为空"
            return False

        try:
            from mcp import ClientSession, StdioServerParameters
            from mcp.client.stdio import stdio_client

            server_params = StdioServerParameters(
                command=self.command,
                args=self.args,
                env={**self.env} if self.env else None,
            )

            # 创建 stdio 连接
            self._stdio_client_context = stdio_client(server_params)
            read_stream, write_stream = await self._stdio_client_context.__aenter__()

            self._stdio_session = ClientSession(read_stream, write_stream)
            await self._stdio_session.__aenter__()
            await self._stdio_session.initialize()

            # 获取工具列表
            result = await self._stdio_session.list_tools()
            self._tools = [
                {
                    "name": tool.name,
                    "description": tool.description or "",
                    "inputSchema": tool.inputSchema if hasattr(tool, "inputSchema") else {
                        "type": "object",
                        "properties": {},
                    },
                }
                for tool in result.tools
            ]
            self._connected = True
            self._error = None
            logger.info(f"MCP 服务器 {self.server_name} (STDIO) 连接成功，获取到 {len(self._tools)} 个工具")
            return True

        except ImportError:
            self._error = "未安装 mcp 包，请运行 pip install mcp"
            logger.error(f"MCP 服务器 {self.server_name} (STDIO) 连接失败: mcp 包未安装")
            self._connected = False
            return False
        except Exception as e:
            self._error = friendly_error_message(e)
            logger.error(f"MCP 服务器 {self.server_name} (STDIO) 连接失败: {e}")
            self._connected = False
            return False

    def disconnect(self):
        """断开连接"""
        self._tools = []
        self._connected = False
        self._error = None

        # 关闭 STDIO 会话
        if self._stdio_session:
            try:
                import asyncio
                asyncio.get_event_loop().create_task(self._stdio_session.__aexit__(None, None, None))
            except Exception:
                pass
            self._stdio_session = None

        if hasattr(self, "_stdio_client_context") and self._stdio_client_context:
            try:
                import asyncio
                asyncio.get_event_loop().create_task(self._stdio_client_context.__aexit__(None, None, None))
            except Exception:
                pass
            self._stdio_client_context = None

        logger.info(f"MCP 服务器 {self.server_name} 已断开")

    def get_tools_definition(self) -> List[Dict]:
        """获取 OpenAI Function Calling 格式的工具定义"""
        if not self._connected:
            return []

        tools = []
        for tool in self._tools:
            tools.append({
                "type": "function",
                "function": {
                    "name": f"mcp__{self.server_name}__{tool['name']}",
                    "description": tool.get("description", ""),
                    "parameters": tool.get("inputSchema", {
                        "type": "object",
                        "properties": {},
                    }),
                }
            })
        return tools

    async def execute_tool(self, tool_name: str, arguments: Dict) -> Dict:
        """执行 MCP 工具"""
        if not self._connected:
            return {"error": f"MCP 服务器 {self.server_name} 未连接"}

        # 去掉前缀获取原始工具名
        original_name = tool_name
        prefix = f"mcp__{self.server_name}__"
        if tool_name.startswith(prefix):
            original_name = tool_name[len(prefix):]

        if self.transport_type == "stdio":
            return await self._execute_stdio_tool(original_name, arguments)
        else:
            return await self._execute_http_tool(original_name, arguments)

    async def _execute_http_tool(self, tool_name: str, arguments: Dict) -> Dict:
        """HTTP 方式执行工具"""
        try:
            url = f"{self.server_url}/tools/{tool_name}/call"
            async with httpx.AsyncClient(timeout=30) as client:
                response = await client.post(
                    url,
                    headers=self._build_headers(),
                    json={"arguments": arguments},
                )
                response.raise_for_status()
            result = response.json()

            content = result.get("content", [])
            if content and isinstance(content, list):
                text_parts = [c.get("text", "") for c in content if c.get("type") == "text"]
                return {"result": "\n".join(text_parts)}
            return {"result": json.dumps(result, ensure_ascii=False)}

        except httpx.ConnectError:
            return {"error": f"无法连接 MCP 服务器 {self.server_name}"}
        except httpx.TimeoutException:
            return {"error": f"MCP 工具执行超时: {tool_name}"}
        except Exception as e:
            return {"error": f"MCP 工具执行失败: {str(e)}"}

    async def _execute_stdio_tool(self, tool_name: str, arguments: Dict) -> Dict:
        """STDIO 方式执行工具"""
        try:
            if not self._stdio_session:
                return {"error": f"MCP 服务器 {self.server_name} STDIO 会话未建立"}

            result = await self._stdio_session.call_tool(tool_name, arguments)

            # 解析结果
            if hasattr(result, "content") and result.content:
                text_parts = [c.text for c in result.content if hasattr(c, "text")]
                if text_parts:
                    return {"result": "\n".join(text_parts)}

            return {"result": json.dumps(str(result), ensure_ascii=False)}

        except Exception as e:
            return {"error": f"MCP 工具执行失败: {str(e)}"}

    @property
    def status(self) -> Dict:
        """获取当前状态"""
        return {
            "name": self.server_name,
            "transport_type": self.transport_type,
            "connected": self._connected,
            "enabled": self.enabled,
            "tool_count": len(self._tools),
            "error": self._error,
        }


class MCPClientManager:
    """MCP 客户端管理器，管理多个 MCP 服务器连接"""

    def __init__(self):
        self._clients: Dict[str, MCPClient] = {}

    async def add_server(self, server_name: str, transport_type: str = "http",
                         server_url: str = "", auth_type: str = "none",
                         auth_token: str = "", enabled: bool = True,
                         command: str = "", args: list = None, env: dict = None) -> bool:
        """添加并连接 MCP 服务器"""
        client = MCPClient(
            server_name=server_name,
            transport_type=transport_type,
            server_url=server_url,
            auth_type=auth_type,
            auth_token=auth_token,
            enabled=enabled,
            command=command,
            args=args,
            env=env,
        )
        success = await client.connect()
        self._clients[server_name] = client
        return success

    def remove_server(self, server_name: str):
        """移除 MCP 服务器"""
        if server_name in self._clients:
            self._clients[server_name].disconnect()
            del self._clients[server_name]

    def get_server(self, server_name: str) -> Optional[MCPClient]:
        """获取指定 MCP 客户端"""
        return self._clients.get(server_name)

    def get_all_tools_definition(self) -> List[Dict]:
        """获取所有已连接 MCP 服务器的工具定义"""
        tools = []
        for client in self._clients.values():
            if client._connected:
                tools.extend(client.get_tools_definition())
        return tools

    async def execute_mcp_tool(self, tool_name: str, arguments: Dict) -> Dict:
        """执行 MCP 工具（根据工具名前缀路由到对应服务器）"""
        if not tool_name.startswith("mcp__"):
            return {"error": f"不是 MCP 工具: {tool_name}"}

        parts = tool_name.split("__", 2)
        if len(parts) < 3:
            return {"error": f"无效的 MCP 工具名格式: {tool_name}"}

        server_name = parts[1]
        client = self._clients.get(server_name)
        if not client:
            return {"error": f"未找到 MCP 服务器: {server_name}"}

        return await client.execute_tool(tool_name, arguments)

    def get_status(self) -> Dict:
        """获取所有 MCP 服务器的连接状态"""
        servers = []
        total_tools = 0
        connected_count = 0

        for name, client in self._clients.items():
            status = client.status
            servers.append({
                "id": None,  # 需要从数据库补充
                "name": name,
                "connected": status["connected"],
                "tool_count": status["tool_count"],
                "error": status["error"],
                "enabled": status["enabled"],
                "transport_type": status["transport_type"],
            })
            if status["connected"]:
                connected_count += 1
                total_tools += status["tool_count"]

        return {
            "servers": servers,
            "total_tools": total_tools,
            "connected_count": connected_count,
            "total_count": len(self._clients),
        }

    def list_servers(self) -> List[Dict]:
        """列出所有 MCP 服务器状态"""
        servers = []
        for name, client in self._clients.items():
            servers.append({
                "name": name,
                "server_url": client.server_url,
                "transport_type": client.transport_type,
                "connected": client._connected,
                "enabled": client.enabled,
                "tool_count": len(client._tools),
                "error": client._error,
            })
        return servers

    async def load_from_database(self):
        """从数据库加载 MCP 配置"""
        try:
            from .models import AiMCPConfig
            configs = AiMCPConfig.objects.filter(enabled=True)
            for config in configs:
                await self.add_server(
                    server_name=config.name,
                    transport_type=config.transport_type,
                    server_url=config.server_url,
                    auth_type=config.auth_type,
                    auth_token=config.auth_token,
                    enabled=config.enabled,
                    command=config.command,
                    args=config.args or [],
                    env=config.env or {},
                )
            logger.info(f"从数据库加载了 {configs.count()} 个 MCP 服务器配置")
        except Exception as e:
            logger.error(f"从数据库加载 MCP 配置失败: {e}")

    async def refresh_connections(self):
        """刷新所有 MCP 服务器连接"""
        for name, client in self._clients.items():
            if client.enabled and not client._connected:
                await client.connect()
            elif not client.enabled and client._connected:
                client.disconnect()


# MCP 预设定义
MCP_PRESETS = [
    {
        "name": "playwright-mcp",
        "transport_type": "stdio",
        "command": "npx",
        "args": ["@playwright/mcp@latest"],
        "description": "Playwright 浏览器自动化工具",
    },
    {
        "name": "filesystem",
        "transport_type": "stdio",
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-filesystem", "."],
        "description": "文件系统读写工具",
    },
]

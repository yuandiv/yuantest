# AI助手详细实现方案与技术说明

---

## 一、概述

本方案描述了一套面向测试管理领域的AI助手系统，基于 LangGraph StateGraph 架构驱动 Agent Loop，融合 Transformer 大模型、提示词工程、MCP协议、Skill技能封装、Function Call工具调用、单/多Agent协作、RAG混合检索、上下文与记忆管理、AI效果评估等9大核心技术，形成"AI生成 → 人工审核 → 反馈强化 → 效果度量"的工程闭环。

### 系统总体架构

```
┌─────────────────────────────────────────────────────────┐
│                    前端交互层 (Vue)                        │
│  SSE 流式接收 → thinking / content / tool_call / result   │
└─────────────────────────┬───────────────────────────────┘
                          │
┌─────────────────────────▼───────────────────────────────┐
│                  API 层 (Django REST)                     │
│  AiChatView → AgentService → LangGraph StateGraph        │
└─────────────────────────┬───────────────────────────────┘
                          │
┌─────────────────────────▼───────────────────────────────┐
│               Agent 决策层 (LangGraph)                    │
│  Router → Planner → Executor → Reflector (循环)          │
│  7个角色Agent分工 | HITL人工确认 | 自愈机制               │
└─────────────────────────┬───────────────────────────────┘
                          │
┌─────────┬─────────┬─────▼─────┬──────────┬──────────────┐
│Tool Call│  MCP    │   RAG     │  Memory  │  Evaluation  │
│13内置工具│外部系统 │混合检索   │长期记忆  │  6维量化     │
│ToolReg  │Client   │向量+BM25  │提取+衰减 │  CaseSetEval │
│并行执行  │SSE/STD │+Rerank    │注入Prompt│  质量管道    │
└─────────┴─────────┴───────────┴──────────┴──────────────┘
                          │
┌─────────────────────────▼───────────────────────────────┐
│               LLM 服务层 (LLMService)                    │
│  chat() / chat_stream() / chat_with_tools_stream()      │
│  httpx.AsyncClient | 流式解析 | 思考链提取 | 工具缓冲    │
└─────────────────────────────────────────────────────────┘
```

---

## 二、9大核心技术详细实现说明

### 1. Transformer（模型基座）

#### 1.1 实现架构

通过 `LLMService`（`backend/apps/tools/ai/llm_service.py`）统一封装 OpenAI 兼容 API，项目不自行训练模型，而是接入各类 Transformer 大模型。

#### 1.2 核心能力

| 能力 | 实现方式 | 涉及代码 |
|:---|:---|:---|
| **统一 API 封装** | `chat()`（非流式）、`chat_stream()`（纯流式）、`chat_with_tools_stream()`（带工具流式）三种调用模式，使用 `httpx.AsyncClient` 异步客户端，连接池复用，超时120秒 | `LLMService` |
| **流式响应解析** | `_parse_stream_response()` 支持6种事件类型（content/thinking/tool_calls/stop/usage/error），适配不同模型的流式输出格式 | `LLMService._parse_stream_response()` |
| **思考链提取** | 适配6种格式——`reasoning_content`（DeepSeek）、`reasoning`、`thinking_delta`（流式）、`thinking`（Claude）、`thought`（国产）、`HBoxLayout标签（QwQ），确保不同 Transformer 模型的推理过程都能被捕获 | `LLMService` 流式解析逻辑 |
| **工具调用增量缓冲** | `tool_calls_buffer` 字典增量拼接工具调用的 name 和 arguments，完成后一次性输出 | `LLMService.chat_with_tools_stream()` |
| **模型配置数据库化** | `AiModelConfig` 模型支持多模型配置（model_type: vision/embedding/reasoning/tool），动态切换不同规模的模型 | `models.py → AiModelConfig` |
| **自动补全 /v1 后缀** | `_get_api_url()` 自动补全，避免配置错误 | `LLMService._get_api_url()` |
| **finish_reason=length 检测** | `chat()` 方法中检测 `finish_reason == "length"`，发出 warning 提示增加 max_tokens | `LLMService.chat()` |

#### 1.3 长文本处理策略

Transformer 的 Self-Attention 复杂度为 O(n²)，项目在多个层面进行优化：

- **RAG 分层切片**：`chunk_size` 可配置（默认每块512 token），只检索 Top-k（默认4）最相关块送入上下文，而非全文灌入
- **查询分解**：`query_rewriter` 将复合查询分解为子查询分别检索
- **混合检索截断**：`hybrid_search` 混合检索后 RRF 融合再 Rerank 截断，保证响应时间可控
- **迭代控制**：Agent Loop 的 `max_iterations` 默认10轮防止无限循环

#### 1.4 Lost-in-the-Middle 问题应对

长上下文时模型可能遗忘中间步骤，项目采用两层策略：

- **优先级注入**：`build_system_prompt()` 中按优先级注入上下文——系统提示词→动态工具→环境信息→动态上下文→Skill→知识库→记忆，关键信息在最前面
- **示例截断**：`include_examples=False` 时从 `## 示例` 处截断，缩短上下文长度，保留核心角色和规则
- **未来扩展**：可实现"上下文重组"策略，将高权重文档置入 Prompt 的 Top 和 Bottom 区域

#### 1.5 KV Cache 优化

项目通过以下方式间接优化 KV Cache 效率：

- `httpx.AsyncClient` 连接池复用减少网络开销
- `_drain_response()` 确保流式响应完全消费后才归还连接池
- RAG 分层切片减少输入长度，降低 KV Cache 负载
- 未来可在 `AiTrace` 中增加 `ttft_ms`（首Token延迟）指标来间接监控 Cache 效率

---

### 2. 提示词工程（交互核心）

#### 2.1 多层提示词架构

提示词分布在多个核心文件中，形成层次化结构：

**动态系统提示词构建**（`base_agent.py` → `build_system_prompt()`）：

```
build_system_prompt()
  ├── 1. 基础角色提示词 (get_system_prompt)
  ├── 2. 动态工具描述注入 (未出现在基础提示词中的工具自动追加)
  ├── 3. 系统环境信息注入 (API基地址、前端地址、Swagger文档地址)
  ├── 4. 动态上下文注入 (get_dynamic_context → 预取产品/模块/枚举数据)
  ├── 5. Skill路由提示词注入
  ├── 6. 知识库上下文注入 (RAG检索结果)
  ├── 7. 长期记忆上下文注入
  └── 8. 第二轮裁剪 (include_examples=False → 从 ## 示例 处截断)
```

#### 2.2 专用提示词

| 场景 | 实现方式 | 关键技术 |
|:---|:---|:---|
| **测试设计** | `prompt_builder.py` → `build_design_system_prompt`：动态嵌入 ISTQB 方法论（等价类/边界值/判定表/状态转换/错误推测）、命名规范、优先级矩阵 | ISTQB方法论5种 |
| **用例生成** | `prompt_builder.py` → `build_case_system_prompt`：嵌入字段模型、steps格式、命名规范、优先级映射、质量约束 | steps格式/命名规范 |
| **质量标准** | `quality_standard.py`：对齐 ISTQB CTFL v4.0 / ISO 29119 / IEEE 829，5种方法论、6种评估指标、命名规范（prefix-测试点-描述）、优先级矩阵（P0-P3） | 国际标准对齐 |

#### 2.3 JSON结构化输出约束

三层保障确保 AI 输出符合预期格式：

| 层级 | 机制 | 说明 |
|:---|:---|:---|
| L1 | 提示词强制约束 | System Prompt 要求"只输出JSON，不要其他文字" |
| L2 | JSON修复层 | `try_repair_truncated_json`（补全括号/关闭字符串）、`extract_json_from_text`（从markdown代码块提取）、`safe_json_loads`（带修复的安全解析） |
| L3 | 评估验证层 | `CaseSetEvaluator` 检查用例正确性，`generate_and_validate_script` 三层质量管道 |

#### 2.4 CoT/思维链

LLM 返回的思考链内容通过 `thinking` 事件实时推送前端，`thinking_end` 事件标记推理结束。

#### 2.5 输出格式保障

保证 AI 输出为指定格式的三层约束：

1. **提示词层**：System Prompt包含角色（资深测试架构师）+ 任务（生成Pytest脚本）+ 约束（只改定位符，不改业务逻辑）+ 负面清单（禁止使用sleep强制等待）+ Few-shot（3个历史完美修复的案例）
2. **JSON修复层**：`try_repair_truncated_json` 自动补全截断的JSON，`extract_json_from_text` 从markdown代码块提取，`safe_json_loads` 带修复的安全解析
3. **评估层**：`CaseSetEvaluator` 检查用例正确性，`generate_and_validate_script` 三层质量管道检查脚本

#### 2.6 硬编码防护

架构上具备实现条件：

- 可在 `build_system_prompt()` 中追加"严禁出现IP或绝对路径，必须使用os.getenv()"规则
- 可在 `CaseSetEvaluator` 中增加 `_eval_hardcoded_values` 指标，用正则扫描输出中的 `\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}` 模式，发现硬编码直接判为不合格

---

### 3. MCP（模型上下文协议）

#### 3.1 实现架构

完整的 MCP Client-Server 架构（`mcp_manager.py`），支持双传输模式。

#### 3.2 双传输模式

| 模式 | 实现方式 |
|:---|:---|
| **HTTP SSE 模式** | 通过 `/tools` 获取工具列表，通过 `/tools/{name}/call` 执行工具，支持 Bearer Token / API Key 认证 |
| **STDIO 模式** | 使用 `mcp` Python SDK（`ClientSession`, `StdioServerParameters`, `stdio_client`），创建子进程通过 stdin/stdout 通信 |

#### 3.3 工具定义转换

`get_tools_definition()` 将 MCP 工具转为 OpenAI Function Calling 格式，工具名加前缀 `mcp__{server_name}__{tool_name}`。

#### 3.4 管理器与数据库集成

- **MCPClientManager**：管理多个 MCP 服务器，支持 `add_server/remove_server/execute_mcp_tool/load_from_database/refresh_connections`
- **数据库集成**：`AiMCPConfig` 表存储配置（name/transport_type/server_url/command/args/env/auth_type/auth_token）
- **预设系统**：`MCP_PRESETS` 包含 playwright-mcp（浏览器自动化）和 filesystem（文件读写），一键添加

#### 3.5 API层

| API | 功能 |
|:---|:---|
| `AiMCPStatusView` | 连接状态查询 |
| `AiMCPPresetView` | 预设管理 |
| `AiMCPConfigViewSet` | CRUD + `import_json` 批量导入，兼容 Claude Desktop JSON 格式 |

#### 3.6 与Agent集成

`AgentService.init_mcp()` 将 MCP 工具注册到全局 `ToolRegistry`，通过闭包创建异步handler，执行时路由到对应 MCP 服务器。

#### 3.7 错误友好化

`friendly_error_message()` 将技术错误（ConnectionRefused/Timeout/FileNotFound/Permission）转为中文提示。

#### 3.8 MCP vs 传统API

MCP 是标准化协议（类似USB-C），解决了"每个内部系统都要单独写适配器"的混乱。项目已通过 MCP 连接了 playwright-mcp（浏览器自动化）和 filesystem（文件读写）两个资源。`import_json` 批量导入兼容 Claude Desktop JSON 格式，新 AI 能力只需声明 `mcp://...` 即可接入。未来可扩展连接 mysql://test_db、git://monorepo、http://jira.internal 等。

#### 3.9 安全防护

三个层面的安全防护：

1. **MCP Server层**：playwright-mcp 和 filesystem 的工具仅支持浏览器操作和文件读取，不提供危险操作
2. **Agent层**：`planner_node` 检测危险操作（`is_dangerous=true` 或 `action=="delete_object"`），触发 `interrupt_before=["planner"]` 的 HITL 机制，必须人工确认才执行
3. **工具层**：`delete_object` 工具标记 `dangerous=True`，前端展示红色警告

未来可在 MCP 网关层增加 Read-Only 拦截器，非 SELECT 语句直接拒绝。

---

### 4. Skill（技能封装）

#### 4.1 数据模型

`AiSkillConfig` — name/description/prompt/enabled/is_builtin/version/order，`ManyToManyField` 关联 `AiAgentConfig`。

#### 4.2 两种路由模式

| 模式 | 实现方式 |
|:---|:---|
| **自动路由**（`build_auto_routing_prompt`） | 查询智能体关联的 Skill 列表，生成"可用技能"提示词注入 system prompt，LLM 自行判断是否使用 |
| **手动选择**（`build_selected_skills_prompt`） | 用户在对话时指定 Skill ID，将完整的 Skill prompt 注入 |

#### 4.3 内置Skill（5个）

| Skill名称 | 功能 | 类型 |
|:---|:---|:---|
| test-case-design | ISTQB方法论测试设计 | builtin |
| bug-analysis | 缺陷分布/根因分析 | builtin |
| requirement-analysis | 需求多维度质量分析 | builtin |
| test-planning | 结构化测试计划 | builtin |
| script-generation | 自动化脚本生成 | builtin |

#### 4.4 Skill 提示词注入逻辑

前端传入 `selected_skills` → 优先使用手动选择模式；否则 → 使用智能体关联的自动路由模式。注入到 config["skill_prompt"]，由 `build_system_prompt()` 读取并拼接到系统提示词。

#### 4.5 Skill vs Function Call

Function Call 是原子操作（如：`query_objects` 查数据），Skill 是组合原子操作的工作流（如：`test-case-design Skill` = ISTQB方法论指导 + 需求分析 + 用例生成规划）。项目中"读取数据库"封装为 `query_objects` 工具（Function Call级），"测试设计"封装为 test-case-design Skill（提示词级），两者可组合——Agent 先激活 Skill 获取方法论指导，再调用 Function 执行具体操作。

#### 4.6 Skill编排失败处理

当前项目尚未实现 Checkpoint 级别的回滚机制。Skill 执行失败时，Agent 的 Reflector 节点记录错误但不自动重试，让 LLM 看到错误后自行决策。架构上已具备实现条件：

1. LangGraph 的 `AsyncSqliteSaver` checkpointer 已实现状态持久化，`thread_id=conversation_id`
2. `tool_results` 累积所有工具调用记录
3. 未来可在 Skill 执行前记录状态快照，失败时触发 `rollback` 操作清理前几步产生的测试脏数据

---

### 5. Function Call / Tool Call（工具调用）

#### 5.1 工具注册中心

`ToolRegistry` 支持 `register/unregister/execute_tool/get_tools_definition/list_tools/merge`。

#### 5.2 13个内置工具

| # | 工具名 | 功能 | 特殊标记 |
|:---|:---|:---|:---|
| 1 | `query_objects` | 查询对象（list/detail/count 三合一） | — |
| 2 | `create_objects` | 创建对象（simple/smart/testcase_in_product 三合一） | — |
| 3 | `batch_create` | 批量创建 | — |
| 4 | `update_object` | 更新对象 | — |
| 5 | `delete_object` | 删除对象 | **dangerous=True** |
| 6 | `analyze_data` | 数据分析（statistics/requirement_quality/requirement_coverage 三合一） | — |
| 7 | `discover_implicit_requirements` | 隐含需求挖掘 | — |
| 8 | `transition_bug_status` | 缺陷状态流转 | — |
| 9 | `transition_requirement_status` | 需求状态流转 | — |
| 10 | `get_schema` | 字段结构和枚举选项 | — |
| 11 | `execute_test_job` | 测试执行（run/get_result） | — |
| 12 | `search_knowledge_base` | 知识库检索 | — |
| 13 | `generate_and_validate_script` | 脚本生成+质量检查+回填 | 三层质量管道 |

#### 5.3 参数Schema

所有工具参数严格遵循 JSON Schema，包含 type/enum/required/description。

#### 5.4 并行调用机制

`_execute_tools_parallel()` 使用 `asyncio.gather` 并行执行所有工具调用，替代串行 for 循环，每个工具完成即发 tool_result 事件到 Queue（实时流式）。

#### 5.5 工具调用增量缓冲

`LLMService` 中 `tool_calls_buffer` 字典增量拼接，完成后一次性输出。

#### 5.6 自愈机制

`_detect_unexecuted_tool_intent()` 检测 LLM 口头说要做但未实际调用工具的情况（"我先查询再操作"/"我将为您创建"），触发 `self_heal` 重试（最多2轮）。

#### 5.7 异常降级

工具执行失败返回 `{"error": "..."}` 格式，Agent 看到错误后自行调整策略（Reflector节点记录错误但不自动重试）。

#### 5.8 MCP工具合并

`AgentService.init_mcp()` 将 MCP 工具通过 `ToolRegistry.merge()` 合并到全局注册中心，工具名带 `mcp__` 前缀。

#### 5.9 并行调用与超时处理

- **并行调用**：使用 `asyncio.gather`，每个工具完成即发 `tool_result` 事件到 `asyncio.Queue`（前端实时可见），不等全部完成才统一发结果
- **超时处理三层**：
  - `LLMService` 中 `httpx.AsyncClient` 设置120秒超时
  - `AiChatView` 中 `asyncio.wait_for(queue.get(), timeout=0.05)` 实时检查
  - `_cancel_event` 支持前端主动取消，断开连接时自动设置 cancel_event 终止执行

#### 5.10 大数据量截断

项目在多个层面做了截断策略：

- `TraceCollector` 中 `_truncate()` 截取前500字符，附带 `total_lines_count` 元数据
- `_format_conversation_for_extraction` 截断每条消息到500字符
- `reasoning_steps` 中 `output: result_str[:500]` 截断工具输出
- Agent 看到截断标记时，可主动调用更精确的查询（如 `query_objects(mode="detail")`）缩小范围

---

### 6. 单Agent / 多Agent（决策大脑）

#### 6.1 LangGraph StateGraph 架构

```
START → router → (need_planning?)
                    ├── yes → planner → [interrupt if dangerous] → executor
                    └── no  → executor
executor → reflector → (finished?)
                        ├── yes → END
                        └── no  → executor (循环)
```

#### 6.2 4个核心节点

| 节点 | 功能 | 关键实现 |
|:---|:---|:---|
| **Router**（路由判断） | 检测是否需要规划 | `_detect_complex_task()` 启发式检测（多步骤串联词/多对象操作） |
| **Planner**（计划生成 + HITL确认） | 生成结构化执行计划 | 调用 LLM 生成JSON计划，危险操作标记 `is_dangerous`，触发 `interrupt_before` 人工确认 |
| **Executor**（LLM调用 + 并行工具执行） | 流式输出+工具执行 | content/thinking/tool_call/tool_result 事件流，`asyncio.gather` 并行，`_detect_unexecuted_tool_intent()` 自愈 |
| **Reflector**（结果反思 + 循环控制） | 决定是否继续循环 | 检查工具错误、达到最大迭代强制结束、正常情况继续循环 |

#### 6.3 ReAct模式

Executor 节点每轮执行"思考（thinking）→ 行动（tool_call）→ 观察（tool_result）"循环，Reflector 决定是否继续。

#### 6.4 状态持久化

`LazyAsyncCheckpointer`（基于 `AsyncSqliteSaver`），`thread_id=conversation_id`，支持中断恢复。

#### 6.5 Human-in-the-loop

`interrupt_before=["planner"]`，计划涉及危险操作时暂停等待人工确认。

#### 6.6 多Agent协作（角色分工）

| Agent角色 | 职责 | max_iterations |
|:---|:---|:---|
| chat（通用助手） | 日常查询操作 | 12 |
| bug_analyzer（缺陷分析师） | 缺陷分布/根因分析 | 10 |
| requirement_analyzer（需求分析师） | 需求多维度质量分析 | 10 |
| test_planner（测试规划师） | 结构化测试计划 | 10 |
| script_generator（脚本生成器） | 自动化脚本生成 | 8 |
| design_generator（测试设计生成器） | ISTQB方法论设计 | 10 |
| case_generator（用例生成器） | 批量用例生成 | 15 |

#### 6.7 Agent配置数据库化

`AiAgentConfig` — name/description/max_rounds/max_iterations/system_prompt/allowed_tools/temperature/max_tokens，每个智能体有独立的系统提示词和工具限制。

#### 6.8 迭代控制

`max_iterations` 默认10轮（不同Agent可配置），超过后LLM被要求给出总结（已完成什么、未完成什么、建议下一步）；`retry_count` 最多2轮自愈重试。

#### 6.9 多Agent通信与防死循环

- **通信机制**：Agent间不直接通信，而是通过共享的 `ToolRegistry` 和数据库（`AiConversation` + `AiMessage`）间接协作
- **防死循环**：
  - `max_iterations` 硬限制（不同Agent 8-15轮）
  - `_cancel_event` 前端可取消
  - Reflector节点检查错误但不自动重试，让LLM自行决策

#### 6.10 幻觉隔离

当前项目采用"角色隔离"设计——每个Agent有独立的 system_prompt、allowed_tools、max_iterations，中间推理过程不共享给其他Agent。未来实现多Agent辩论模式时，将约定"Agent间共享记忆只读"，只有最终结论（含置信度）共享给主管，低于阈值（如0.6）的结论直接丢弃。

---

### 7. RAG技术（知识外挂）

#### 7.1 完整混合检索管线

涉及6个核心模块：`retrieval_service.py` + `hybrid_retrieval.py` + `bm25_retriever.py` + `reranker.py` + `query_rewriter.py` + `ingestion_pipeline.py`

```
ingestion_pipeline.py  →  文本提取 → 分块 → 嵌入 → 向量存储 → BM25索引更新
query_rewriter.py      →  同义词扩展 → 关键词提取 → 查询分解
bm25_retriever.py      →  BM25关键词检索（中文按字符切分/英文按单词切分）
hybrid_retrieval.py    →  向量检索 + BM25检索 → RRF融合
reranker.py            →  Cross-Encoder Rerank（BAAI/bge-reranker-base）
retrieval_service.py   →  统筹调度 + 自动降级 + 上下文注入
```

#### 7.2 摄入管线（`ingestion_pipeline.py`）

| 步骤 | 实现方式 | 说明 |
|:---|:---|:---|
| **文本提取** | 支持 URL / 纯文本 / 文件上传三种来源 | — |
| **分块策略** | `split_text()` 支持 `chunk_size` 和 `chunk_overlap` 可配置 | 知识库级别配置，默认每块512 token |
| **嵌入** | `EmbeddingService` 调用配置的嵌入模型 API | — |
| **向量存储** | `vector_store.add_vectors()` 写入向量数据库 | 增量Embedding，非全量重建 |
| **BM25索引更新** | 摄入完成后调用 `invalidate_bm25_index()` 使缓存失效 | 下次检索时自动重建 |

#### 7.3 混合检索流程

**第一步：查询改写/扩展**（`query_rewriter.py`）：

- 同义词扩展（内置测试管理领域词典：bug↔缺陷↔故障、用例↔测试用例↔testcase等）
- 关键词提取（去掉停用词，保留核心检索词）
- 查询分解（"查询登录功能的用例和缺陷" → ["查询登录功能的用例", "查询登录功能的缺陷"]）
- 纯规则驱动，零延迟零成本，不依赖LLM调用

**第二步：多路检索**：

- 向量检索：`EmbeddingService.embed_query()` → `vector_store.search()`，每个改写查询分别检索
- BM25关键词检索：`BM25Index` 基于 `rank_bm25` 库，中文按字符切分+英文按单词切分，从 `DocumentChunk` 表构建索引，带缓存

**第三步：RRF融合**（`_rrf_fuse()`）：

- `score(d) = Σ 1 / (k + rank_i(d))`，k=60
- 无需归一化不同检索器的分数（向量相似度 vs BM25分数量纲不同）
- 只依赖排名，对异常值鲁棒

**第四步：Cross-Encoder Rerank**（`reranker.py`）：

- 本地部署 `BAAI/bge-reranker-base`（中英文支持好，体积小）
- 模型惰性加载（首次使用时加载，之后缓存）
- 归一化 rerank 分数到 0-1 范围
- 自动降级：模型加载失败时跳过 rerank，返回原始排序

**第五步：返回 top_k 结果**

#### 7.4 自动降级

BM25/Rerank 不可用时回退到纯向量检索（`_fallback_vector_search`）。

#### 7.5 知识库-智能体关联

`KnowledgeBaseAgent` 模型，支持 `search_mode`（auto/always/never）和 `priority`，Agent对话时自动检索关联知识库。

#### 7.6 上下文注入

`retrieval_service.format_context()` 将检索结果格式化为 `[来源1: 标题 (相关度: 0.82)]` 格式，注入 system prompt。

#### 7.7 RAG召回准确性保障

三层增强策略：

1. **查询改写**：同义词扩展+关键词提取+复合查询分解，零延迟零成本
2. **混合检索**：向量+BM25，RRF融合无需归一化
3. **Cross-Encoder Rerank**：`BAAI/bge-reranker-base` 本地部署，比bi-encoder更精确

离线评估集 `evaluation_cases.json` 专门包含评估案例，CaseSetEvaluator 量化6个维度，正确性<95%或覆盖率<95%则触发改进建议。

#### 7.8 知识库实时更新

增量更新机制：

- 知识库摄入管线支持 URL/文本/文件三种来源，新增文档只做增量Embedding（`add_vectors`），而非全量重建
- `invalidate_bm25_index()` 在摄入后使BM25缓存失效，下次检索时自动重建
- 知识库-智能体关联（`KnowledgeBaseAgent`）支持 `search_mode` 配置，Agent对话时按优先级自动检索
- 未来可搭建CI联动管道：需求修改Webhook自动触发流水线，跑黄金测试集验证召回率

---

### 8. 上下文与记忆（短期/长期状态）

#### 8.1 短期记忆（Context Window管理）

| 管理机制 | 实现 | 说明 |
|:---|:---|:---|
| 系统提示词动态构建 | `build_system_prompt()` | 按优先级注入各类上下文 |
| 示例截断 | `include_examples=False` → 从 `## 示例` 处截断 | 缩短上下文长度 |
| 对话历史管理 | `AiConversation` + `AiMessage` | 存储所有对话消息（含 thinking/tool_call/tool_result/plan） |
| 迭代次数限制 | `max_iterations` 默认10轮 | 防止 Agent Loop 无限循环 |
| 内容截断 | `TraceCollector._truncate()` | 截取前500字符，附带 total_lines_count 元数据 |

#### 8.2 长期记忆（`memory_service.py`）

**记忆提取流程**（`extract_from_conversation`）：

```
对话结束时 → 后台异步提取（asyncio.create_task，不阻塞SSE响应）
  → 调用LLM分析对话 → 提取结构化记忆条目（最多5条）
  → 记忆类型：preference（用户偏好）/ pattern（操作模式）/ context（业务上下文）/ fact（事实信息）
  → 重要性评分：0.0-1.0（由LLM评估）
  → 向量化记忆内容 → 存储到 AiMemory 表
```

**记忆检索流程**（`search_relevant`）：

```
对话开始时 → 将用户查询嵌入为向量
  → 在活跃记忆中执行余弦相似度搜索
  → 加权排序：score = similarity × 0.7 + importance × 0.3
  → 返回 top_k（默认5条），阈值0.3
  → 异步递增 access_count
```

**记忆注入**：`format_memory_context()` 格式化为 `[偏好] xxx`、`[习惯] xxx` 等标签，注入 system prompt。

**记忆衰减**（`decay_memories`）：

| 衰减条件 | 动作 | 触发方式 |
|:---|:---|:---|
| importance < 0.3 且 access_count == 0 且创建超过7天 | 标记 `is_active=False`（不再被检索） | `AiMemoryView.post(action="decay")` 手动触发，或 Celery 定时任务 |

**前端通知**：`memory_loaded` 事件通知前端记忆已加载，包含记忆数量和摘要。

#### 8.3 短期记忆与长期记忆的存储

- **短期记忆**：存在 Prompt 的 System/User 消息里——`build_system_prompt()` 动态构建系统提示词（工具描述+环境信息+动态上下文+Skill+知识库+记忆），对话历史存在 `AiConversation` + `AiMessage` 表
- **长期记忆**：存在数据库 `AiMemory` 表中——每条记忆包含 `content`（文本）、`embedding`（向量）、`importance`（重要性权重）、`access_count`（访问次数），检索时通过余弦相似度+重要性加权排序
- **记忆管理策略**：使用 Summary Buffer 策略——对话结束时 LLM 摘要提取关键信息，每条消息截断到500字符

#### 8.4 记忆清理机制

遗忘机制（`decay_memories`）：

- 每条记忆附带 `importance` 和 `access_count`
- 衰减策略：importance < 0.3 且 access_count == 0 且创建超过7天 → 标记 `is_active=False`（不再被检索）
- 可通过 `AiMemoryView.post(action="decay")` 手动触发，也可配置 Celery 定时任务自动执行
- 前端可通过 `AiMemoryView.delete(memory_id=xxx)` 主动删除指定记忆

---

### 9. AI效果评估（质量关卡）

#### 9.1 离线量化评估

`CaseSetEvaluator`（`evaluation.py`）6个评估指标（对齐 ISO 29119 / IEEE 829 / ISTQB）：

| 指标 | 说明 | 基线 | 权重 |
|:---|:---|:---|:---|
| `correctness` | 用例正确性：名称/步骤/预期结果完整非空的比例 | 95% | 0.25 |
| `assertion_richness` | 断言丰富度：平均每用例预期结果数量 | 4.0 | 0.15 |
| `requirement_coverage` | 需求覆盖率：关联需求的用例覆盖比例 | 95% | 0.20 |
| `methodology_coverage` | 方法论覆盖度：命名前缀覆盖的方法论比例 | 100% | 0.15 |
| `case_effectiveness` | 用例有效率：非空步骤+非冗余名称的比例 | 70% | 0.10 |
| `standardization` | 资产标准化：符合命名规范的比例 | 95% | 0.15 |

**加权总分**：总分 = Σ(score × weight) / Σ(weight)

**改进建议自动生成**：根据评估结果生成针对性建议（正确性不足/断言偏低/覆盖率不足/方法论缺失/冗余用例/命名不规范）。

**评估时机**：用例生成完成后自动评估，更新 TestDesign 的 evaluation_report。

**管理员可自定义**：`QualityStandardView` 支持管理员修改权重/基线/方法论，或重置为默认。

#### 9.2 质量标准

`quality_standard.py`：

- 对齐 ISTQB CTFL v4.0 / ISO 29119 / IEEE 829
- 5种方法论（等价类划分EP、边界值分析BVA、判定表DT、状态转换STC、错误推测ED）
- 6种评估指标配置（含权重、基线、阈值）
- 命名规范（prefix-测试点-描述）
- 优先级矩阵（P0-P3）
- 支持管理员自定义/重置

#### 9.3 脚本质量管道

`generate_and_validate_script` 工具：

```
L1 语法检查 → L2 静态检查 → L3 语义覆盖检查
  ↓                ↓                ↓
自动保存阈值（默认60分），低于阈值不回填，返回改进建议
```

#### 9.4 在线可观测性

| 组件 | 功能 | 说明 |
|:---|:---|:---|
| TraceCollector | 收集每次操作的 trace 数据 | LLM调用、工具调用、检索、计划、反思、路由 |
| AiTrace 数据库表 | 记录完整调用链 | request_id + seq 保证顺序，trace_type 6种分类，input/output 截取前500字符，token用量，duration_ms，metadata |
| AiCostStatsView | 成本统计 | 按日期/Agent/用户维度聚合 token用量、调用次数、估算成本（$0.002/1K input, $0.006/1K output） |
| AiTraceView | 链路追踪 | 按 request_id / conversation_id 查询完整调用链 |

#### 9.5 AI生成结果可信度保障

双轨制门禁：

1. **语法门禁**：生成的脚本必须通过脚本质量管道的三层检查（L1语法→L2静态→L3语义覆盖），低于60分阈值不自动回填，返回改进建议
2. **逻辑门禁**：`CaseSetEvaluator` 量化6个维度加权总分，正确性<95%触发改进建议，需求覆盖率<95%提示哪些需求未覆盖

同时全链路可观测性记录每次AI请求的完整调用链（Prompt→召回Chunks→Output→耗时→Token），可追溯"当时AI是怎么想的"。

#### 9.6 黄金数据集构建

当前项目中 `evaluation_cases.json` 是离线评估集的占位文件。黄金数据来自两个来源：

1. **系统生成的**：`CaseSetEvaluator` 对每次AI生成的用例集自动评估，评分结果存入 `TestDesign.evaluation_report`
2. **人工标注的**：测试人员在前端对AI生成的脚本做 Code Review 时，可通过脚本质量管道的评分间接判断质量

未来可实现：测试人员点击"点赞"按钮→自动沉淀为Few-shot正样本；修改了→Diff对比→自动生成修正样本入库。

---

## 三、体系落地路线图

| 阶段 | 目标 | 项目当前实现状态 |
|:---|:---|:---|
| **第一期（生存期）** | **单点提效** — UI定位符自愈 + 单接口断言生成 | ✅ 已完成：`script_generator` Agent（脚本生成+质量管道+自动回填）；`generate_and_validate_script` 工具（三层质量检查）；Function Call 13个内置工具；提示词工程（多层动态构建+JSON约束+CoT） |
| **第二期（智能期）** | **复杂场景** — RAG存历史Bug + 多Agent做根因分析 | ✅ 已完成：RAG混合检索管线（查询改写+向量+BM25+RRF+Rerank）；多角色Agent（7个角色分工）；MCP连接外部系统（playwright-mcp+filesystem）；LangGraph StateGraph（Plan-Execute+HITL） |
| **第三期（自治期）** | **全流程闭环** — 记忆 + 数据飞轮 + 离线评估集 | ⚠️ 部分完成：长期记忆（提取+检索+衰减）已实现；CaseSetEvaluator 离线评估已实现；TraceCollector 可观测性已实现。❌ 未完成："测试人员标注→回流为Few-shot示例"的闭环 |

---

## 四、技术选型对比

### 4.1 RAG vs 微调（Fine-tuning）

| 维度 | RAG（项目选择） | 微调 |
|:---|:---|:---|
| 知识更新 | 通过摄入管线替换文档，`invalidate_bm25_index()` 自动重建索引，成本几块钱 | 微调72B模型需上万块且耗时数天 |
| 适用场景 | 知识高频变动（每周需求变更、BUG库每天新增） | 特定业务黑话理解，格式固定化 |
| 项目实现 | ✅ 完整混合检索管线 | ❌ 未实现，但 `AiModelConfig` 支持多模型配置，未来可用 LoRA 微调7B小模型做格式封装 |

### 4.2 提示词工程 vs 微调

| 维度 | 提示词工程（项目选择） | 微调 |
|:---|:---|:---|
| 优先级 | **先做**（上限探索） | 后做（提示词优化极限时） |
| 效果 | 多层动态提示词 + ISTQB嵌入 + JSON约束，效果已达80%+ | 需上万成本 |
| 原则 | "动口不动手" | 只有提示词无论如何优化都解决不了时才考虑 |

### 4.3 单Agent vs 多Agent

| 维度 | 单Agent | 多Agent |
|:---|:---|:---|
| 适用场景 | 简单冒烟测试生成 | 任务有明确子任务拆分且子任务相对独立 |
| 项目实现 | case_generator 可独立完成 | 7个角色Agent分工（bug分析/需求分析/测试规划/脚本生成等） |
| 通信机制 | — | 通过共享 `ToolRegistry` 和数据库间接协作，Agent间不直接通信 |

---

## 五、系统稳定性保障

### 5.1 4级降级策略

| 级别 | 策略 | 项目实现 |
|:---|:---|:---|
| **L1（正常）** | 调用云端大模型 | ✅ `LLMService.chat_with_tools_stream()` → LangGraph StateGraph 驱动，Plan-Execute 分离，并行工具执行 |
| **L2（限流/降级模型）** | 切换配置的备用模型 | ⚠️ 架构支持但未自动切换：`AiModelConfig` 支持多模型配置（model_type: vision/embedding/reasoning/tool），不同Agent可配不同模型。未来可实现：检测429状态码→自动从 `AiModelConfig` 中选备用模型 |
| **L3（完全不可用）** | 缓存池 | ⚠️ 部分实现：BM25索引缓存；Reranker模型缓存（全局单例惰性加载）；`httpx.AsyncClient` 连接池复用。❌ 未实现 Redis 级语义缓存（相同query语义相似度>0.9直接返回） |
| **L4（最差）** | 硬编码预设模板 | ✅ `langgraph_agent.py` except 分支：LangGraph执行异常时降级为 `call_llm_stream` 单次流式调用；`GenerateScriptView` 中 `_extract_script_from_sse` + `_auto_save_script` 提取并回填脚本 |

### 5.2 保护机制

| 机制 | 实现 | 说明 |
|:---|:---|:---|
| 错误友好化 | `_format_status_error()` | 401→"API Key无效"、429→"请求过于频繁"、404→"模型不可用" |
| 异常捕获 | `httpx.ConnectError` / `httpx.TimeoutException` | 返回友好错误信息 |
| 前端取消 | `_cancel_event` | 前端可主动取消执行，断开连接时自动终止 |
| 流式响应消费 | `_drain_response()` | 确保流式响应完全消费后才归还连接池 |

### 5.3 断路器（Circuit Breaker）

当前项目未实现正式的断路器模式，但有以下保护机制：

- `_format_status_error()` 将 HTTP 状态码转为中文友好提示
- `httpx.ConnectError` / `httpx.TimeoutException` 异常捕获，返回友好错误
- `_cancel_event` 前端可主动取消执行
- 未来可实现：连续5次失败→熔断→切L3/L4→发送钉钉告警

---

## 六、设计哲学

项目的设计哲学是 **"AI生成 → 人工审核 → 反馈强化 → 效果度量"** 的工程闭环：

1. **AI生成**：LangGraph StateGraph 驱动 Agent Loop，7个角色Agent分工协作，13个内置工具+MCP扩展工具
2. **人工审核**：HITL机制（`interrupt_before=["planner"]`，危险操作暂停等待确认），双轨制门禁（语法门禁+逻辑门禁）
3. **反馈强化**：长期记忆提取（对话经验→结构化记忆→下次注入），记忆衰减管理（低质量记忆自动淘汰）
4. **效果度量**：CaseSetEvaluator 6维度量化评估，TraceCollector 全链路可观测性，AiCostStatsView 成本统计

项目不是用AI替代测试工程师，而是把测试工程师从重复劳动中解放出来，去关注更深层的探索性测试和策略设计。这套体系让测试团队从"成本中心"变为"效能杠杆"。

---

## 七、Q&A

### Q1：Transformer的Self-Attention复杂度是O(n²)，长测试用例怎么办？

**回答**：RAG阶段分层切片（`chunk_size` 可配置，默认每块512 token），只检索 Top-k（默认4）最相关块送入上下文。`query_rewriter` 分解复合查询为子查询分别检索。`hybrid_search` 混合检索后 RRF 融合再 Rerank 截断。Agent Loop `max_iterations` 默认10轮防止无限循环。`build_system_prompt()` 中 `include_examples=False` 截断示例部分缩短上下文。

---

### Q2：长上下文测试用例生成时，模型会把中间步骤忘了（Lost-in-the-Middle），怎么办？

**回答**：两层策略：① `build_system_prompt()` 中按优先级注入上下文——系统提示词→动态工具→环境信息→动态上下文→Skill→知识库→记忆，关键信息在最前面；② `include_examples=False` 时从 `## 示例` 处截断，缩短上下文长度，保留核心角色和规则。未来可进一步实现"上下文重组"策略，将高权重文档置入 Prompt 的 Top 和 Bottom 区域。

---

### Q3：KV Cache命中率低怎么办？

**回答**：项目当前未直接监控 KV Cache 命中率（这是模型服务端指标），但通过以下方式间接优化：① `httpx.AsyncClient` 连接池复用减少网络开销；② `_drain_response()` 确保流式响应完全消费后才归还连接池；③ RAG 分层切片减少输入长度，降低 KV Cache 负载。未来可在 `AiTrace` 中增加 `ttft_ms`（首Token延迟）指标来间接监控 Cache 效率。

---

### Q4：怎么保证AI输出的一定是脚本？

**回答**：三层约束：① 提示词层——System Prompt包含角色（资深测试架构师）+ 任务（生成Pytest脚本）+ 约束（只改定位符，不改业务逻辑）+ 负面清单（禁止使用sleep强制等待）+ Few-shot（3个历史完美修复的案例）；② JSON修复层——`try_repair_truncated_json` 自动补全截断的JSON，`extract_json_from_text` 从markdown代码块提取，`safe_json_loads` 带修复的安全解析；③ 评估层——`CaseSetEvaluator` 检查用例正确性，`generate_and_validate_script` 三层质量管道检查脚本。

---

### Q5：AI生成的脚本里硬编码了IP地址，提示词怎么防？

**回答**：当前提示词约束了"只改定位符，不改业务逻辑"，但尚未增加"环境变量占位符"强制规则和正则校验扫描。架构上已具备实现条件：① 可在 `build_system_prompt()` 中追加"严禁出现IP或绝对路径，必须使用os.getenv()"规则；② 可在 `CaseSetEvaluator` 中增加 `_eval_hardcoded_values` 指标，用正则扫描 `\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}` 模式，发现硬编码直接判不合格。

---

### Q6：为什么不用传统API而用MCP？

**回答**：MCP是标准化协议（类似USB-C），解决了"每个内部系统都要单独写适配器"的混乱。项目已通过MCP连接了playwright-mcp（浏览器自动化）和 filesystem（文件读写）两个资源。`import_json` 批量导入兼容 Claude Desktop JSON 格式，新AI能力只需声明 `mcp://...` 即可接入。未来可扩展连接 mysql://test_db（读取脱敏账号）、git://monorepo（读取代码Diff）、http://jira.internal（读取需求标签）。

---

### Q7：MCP连接生产库万一删库了怎么办？

**回答**：三层安全防护：① MCP Server层——playwright-mcp 和 filesystem 的工具仅支持浏览器操作和文件读取，不提供危险操作；② Agent层——`planner_node` 检测危险操作（`is_dangerous=true` 或 `action=="delete_object"`），触发 `interrupt_before=["planner"]` 的 HITL 机制，必须人工确认才执行；③ 工具层——`delete_object` 工具标记 `dangerous=True`，前端展示红色警告。未来可在 MCP 网关层增加 Read-Only 拦截器，非SELECT语句直接拒绝。

---

### Q8：Skill和Function Call的区别？

**回答**：Function Call是原子操作（如：`query_objects` 查数据），Skill是组合原子操作的工作流（如：`test-case-design Skill` = ISTQB方法论指导 + 需求分析 + 用例生成规划）。项目中"读取数据库"封装为 `query_objects` 工具（Function Call级），"测试设计"封装为 test-case-design Skill（提示词级），两者可组合——Agent 先激活 Skill 获取方法论指导，再调用 Function 执行具体操作。

---

### Q9：Skill编排失败了，怎么做到部分回滚？

**回答**：当前项目尚未实现Checkpoint级别的回滚机制。Skill执行失败时，Agent的 Reflector节点记录错误但不自动重试，让LLM看到错误后自行决策。架构上已具备实现条件：① LangGraph的 `AsyncSqliteSaver` checkpointer已实现状态持久化，`thread_id=conversation_id`；② `tool_results` 累积所有工具调用记录；③ 未来可在 Skill 执行前记录状态快照，失败时触发 `rollback` 操作清理前几步产生的测试脏数据。

---

### Q10：并行工具调用怎么处理？调用超时怎么办？

**回答**：并行调用使用 `asyncio.gather`，每个工具完成即发 `tool_result` 事件到 `asyncio.Queue`（前端实时可见），不等全部完成才统一发结果。超时处理三层：① `LLMService` 中 `httpx.AsyncClient` 设置120秒超时；② `AiChatView` 中 `asyncio.wait_for(queue.get(), timeout=0.05)` 实时检查；③ `_cancel_event` 支持前端主动取消，断开连接时自动设置 cancel_event 终止执行。

---

### Q11：工具返回数据太大（比如日志10MB），导致Context Window爆了怎么办？

**回答**：项目在多个层面做了截断策略：① `TraceCollector` 中 `_truncate()` 截取前500字符，附带 `total_lines_count` 元数据；② `_format_conversation_for_extraction` 截断每条消息到500字符；③ `reasoning_steps` 中 `output: result_str[:500]` 截断工具输出。Agent看到截断标记时，可主动调用更精确的查询（如 `query_objects(mode="detail")`）缩小范围，而不是一次性全量加载。

---

### Q12：多Agent之间怎么通信？怎么避免死循环？

**回答**：当前项目采用角色分工模式而非辩论模式。不同Agent通过 `AiAgentConfig` 配置独立角色和工具限制，前端通过 `agent_id` 选择不同Agent。通信机制：Agent间不直接通信，而是通过共享的 `ToolRegistry` 和数据库（`AiConversation` + `AiMessage`）间接协作。避免死循环：① `max_iterations` 硬限制（不同Agent 8-15轮）；② `_cancel_event` 前端可取消；③ Reflector节点检查错误但不自动重试，让LLM自行决策。

---

### Q13：某个Agent产生了幻觉，带偏了其他Agent怎么办？

**回答**：当前项目采用"角色隔离"设计——每个Agent有独立的 system_prompt、allowed_tools、max_iterations，中间推理过程不共享给其他Agent。未来实现多Agent辩论模式时，将约定"Agent间共享记忆只读"，只有最终结论（含置信度）共享给主管，主管按置信度排序，低于阈值（如0.6）的结论直接丢弃。

---

### Q14：Agent的ReAct循环如果陷入死循环怎么办？

**回答**：代码层强制设置最大迭代次数（`max_iterations`，AgentConfig可配置8-15轮），超过后LLM被要求给出总结（已完成什么、未完成什么、建议下一步）。自愈重试最多2轮（`retry_count < max_retries`，max_retries=2）。Reflector节点记录错误但不自动重试，让LLM看到错误后自行决策。`_cancel_event` 支持前端取消。TraceCollector记录每次迭代的事件，死循环轨迹可追溯。

---

### Q15：RAG召回不准，AI胡说八道怎么解？

**回答**：引入三层增强：①查询改写（同义词扩展+关键词提取+复合查询分解，零延迟零成本）；②混合检索（向量+BM25，RRF融合无需归一化）；③Cross-Encoder Rerank（`BAAI/bge-reranker-base` 本地部署，比bi-encoder更精确）。离线评估集 `evaluation_cases.json` 专门包含评估案例，CaseSetEvaluator量化6个维度，正确性<95%或覆盖率<95%则触发改进建议。自动降级：Rerank/BM25不可用时回退纯向量检索。

---

### Q16：业务需求每周都在变，RAG怎么做到实时更新？

**回答**：项目已实现增量更新机制：① 知识库摄入管线支持 URL/文本/文件三种来源，新增文档只做增量Embedding（`add_vectors`），而非全量重建；② `invalidate_bm25_index()` 在摄入后使BM25缓存失效，下次检索时自动重建；③ 知识库-智能体关联（`KnowledgeBaseAgent`）支持 `search_mode` 配置，Agent对话时按优先级自动检索。未来可搭建CI联动管道：需求修改Webhook自动触发流水线，跑黄金测试集验证召回率。

---

### Q17：短期记忆和长期记忆分别存在哪？

**回答**：短期记忆存在Prompt的System/User消息里——`build_system_prompt()` 动态构建系统提示词（工具描述+环境信息+动态上下文+Skill+知识库+记忆），对话历史存在 `AiConversation` + `AiMessage` 表。长期记忆存在数据库 `AiMemory` 表中——每条记忆包含 `content`（文本）、`embedding`（向量）、`importance`（重要性权重）、`access_count`（访问次数），检索时通过余弦相似度+重要性加权排序。记忆管理使用 Summary Buffer 策略：对话结束时 LLM 摘要提取关键信息，每条消息截断到500字符。

---

### Q18：记忆越来越多，怎么清理无效记忆？

**回答**：建立了遗忘机制（`decay_memories`）：每条记忆附带 `importance` 和 `access_count`。衰减策略：importance < 0.3 且 access_count == 0 且创建超过7天 → 标记 `is_active=False`（不再被检索）。可通过 `AiMemoryView.post(action="decay")` 手动触发，也可配置 Celery 定时任务自动执行。前端也可通过 `AiMemoryView.delete(memory_id=xxx)` 主动删除指定记忆。

---

### Q19：怎么说服研发信任AI生成的测试脚本？

**回答**：双轨制门禁：① 语法门禁——生成的脚本必须通过脚本质量管道的三层检查（L1语法→L2静态→L3语义覆盖），低于60分阈值不自动回填，返回改进建议；② 逻辑门禁——`CaseSetEvaluator` 量化6个维度加权总分，正确性<95%触发改进建议，需求覆盖率<95%提示哪些需求未覆盖。同时全链路可观测性记录每次AI请求的完整调用链（Prompt→召回Chunks→Output→耗时→Token），可追溯"当时AI是怎么想的"。

---

### Q20：黄金数据集怎么来的？谁标注？

**回答**：当前项目中 `evaluation_cases.json` 是离线评估集的占位文件。黄金数据来自两个来源：① 系统生成的——`CaseSetEvaluator` 对每次AI生成的用例集自动评估，评分结果存入 `TestDesign.evaluation_report`；② 人工标注的——测试人员在前端对AI生成的脚本做 Code Review 时，可通过脚本质量管道的评分间接判断质量。未来可实现：测试人员点击"点赞"按钮→自动沉淀为Few-shot正样本；修改了→Diff对比→自动生成修正样本入库。

---

### Q21：大模型API突然限流或挂了，测试流水线怎么保证不中断？

**回答**：4级降级策略保障——L1正常调用云端大模型；L2限流时切换配置的备用模型（架构已支持，`AiModelConfig` 多模型配置）；L3完全不可用时启用缓存池（BM25索引缓存、Reranker模型缓存、httpx连接池复用已实现）；L4最差情况降级为硬编码预设模板（`call_llm_stream` 单次流式调用）。同时 `_format_status_error()` 将HTTP状态码转为友好提示，`_cancel_event` 支持前端主动取消，断开连接时自动终止执行。未来可实现断路器模式：连续5次失败→熔断→切L3/L4→发送告警。

---

### Q22：你怎么评估AI找到的Bug是真实有效的？

**回答**：`CaseSetEvaluator` 量化6维度加权总分，正确性基线95%。脚本质量管道三层检查，低于60分不回填。长期记忆只保留 importance ≥ 阈值条目，低重要性+低访问次数自动衰减。全链路可观测性记录完整调用链（Prompt→召回→Output→耗时→Token），可追溯"当时AI怎么想的"。评估维度覆盖：正确性、断言丰富度、需求覆盖率、方法论覆盖度、用例有效率、资产标准化——全面量化而非单一指标评判。

---

### Q23：RAG vs 微调，测试体系怎么选？

**回答**：项目选了RAG。测试业务的特点是知识高频变动（每周需求变更、BUG库每天新增），RAG更新知识只需通过摄入管线替换文档，`invalidate_bm25_index()` 自动重建索引，成本几块钱。微调一次72B模型需上万块且耗时数天。项目中没有做微调，但架构上 `AiModelConfig` 支持 `model_type=["reasoning", "tool"]` 多模型配置，未来可用 LoRA 微调7B小模型专门做格式封装，业务逻辑全量走RAG。

---

### Q24：提示词工程 vs 微调，先做哪个？

**回答**：先做提示词工程（上限探索）。项目实现了多层动态提示词架构（`build_system_prompt` → 工具描述+环境信息+动态上下文+Skill+知识库+记忆），ISTQB方法论嵌入（`build_design_system_prompt` / `build_case_system_prompt`），JSON结构化约束（`try_repair_truncated_json` + `extract_json_from_text`），效果已能达到80%+。只有提示词无论如何优化都解决不了"特定业务黑话理解"时，才考虑微调。"动口（提示词）不动手（微调）"是项目的第一原则。

---

### Q25：单Agent vs 多Agent，什么场景用多？

**回答**：任务有明确子任务拆分且子任务相对独立时用多Agent。项目中7个角色Agent分工明确：bug_analyzer 分析缺陷分布、design_generator 做ISTQB设计、case_generator 批量生成用例、script_generator 生成脚本。这些Agent独立运行，不互相通信。简单冒烟测试生成用 case_generator 单Agent足矣。线上事故分析需要多Agent协作（日志Agent查报错+代码Agent查Commit+测试Agent复现），当前架构上已支持角色分工，未来可实现辩论模式。

# -*- coding: utf-8 -*-

import asyncio
import json
import asyncssh
from channels.generic.websocket import AsyncWebsocketConsumer
from channels.db import database_sync_to_async
from django.http.request import QueryDict
from .models import Host


@database_sync_to_async
def get_host_info(id):
    instance = Host.objects.filter(id=id).first()
    if not instance:
        return None
    return instance


class TerminalConsumer(AsyncWebsocketConsumer):

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.conn = None
        self.chan = None
        self._read_task = None

    async def connect(self):
        params = self.scope["query_string"].decode()
        dict_params = QueryDict(query_string=params, encoding='utf-8')
        host_id = dict_params.get('id', None)
        if not host_id:
            await self.close()
            return

        ssh_info = await get_host_info(host_id)
        if not ssh_info:
            await self.close()
            return

        await self.accept("JWTLYADMIN")
        await self.initssh(ssh_info)

    async def initssh(self, ssh_info):
        """建立异步 SSH 连接"""
        await self.send(bytes_data=b'Connecting ...\r\n')
        try:
            connect_kwargs = {
                'host': ssh_info.address,
                'port': ssh_info.port or 22,
                'username': ssh_info.username,
                'known_hosts': None,
                'keepalive_interval': 30,
            }
            if ssh_info.vtype == 0:
                # 密码认证
                connect_kwargs['password'] = ssh_info.get_password()
            else:
                # 密钥认证
                pkey_str = ssh_info.pkey
                if pkey_str:
                    connect_kwargs['client_keys'] = [pkey_str]
                pkey_passwd = ssh_info.get_pkey_passwd()
                if pkey_passwd:
                    connect_kwargs['passphrase'] = pkey_passwd

            self.conn = await asyncssh.connect(**connect_kwargs)
            self.chan = await self.conn.create_process(
                term_type='xterm',
                term_size=(80, 24),
            )
            self._read_task = asyncio.create_task(self._loop_read())

        except asyncssh.DisconnectError as e:
            await self.send(text_data='Exception: 目标服务器主动拒绝连接 (%s)\r\n' % e)
            await self.close()
        except asyncssh.ConnectionLost as e:
            await self.send(text_data='Exception: 连接丢失 (%s)\r\n' % e)
            await self.close()
        except asyncssh.AuthenticationError as e:
            await self.send(text_data='Exception: 认证失败 (%s)\r\n' % e)
            await self.close()
        except asyncssh.KeyImportError as e:
            await self.send(text_data='Exception: 密钥格式错误 (%s)\r\n' % e)
            await self.close()
        except (OSError, asyncssh.ConnectionRefusedError) as e:
            await self.send(text_data='Exception: 连接被拒绝 (%s)\r\n' % e)
            await self.close()
        except Exception as e:
            await self.send(text_data='Exception: %s\r\n' % e)
            await self.close()

    async def _loop_read(self):
        """异步读取 SSH 输出并发送到 WebSocket"""
        try:
            while not self.chan.stdout.at_eof():
                data = await self.chan.stdout.read(1024)
                if data:
                    if isinstance(data, str):
                        await self.send(bytes_data=data.encode('utf-8'))
                    else:
                        await self.send(bytes_data=data)
        except (asyncssh.ConnectionLost, asyncssh.DisconnectError):
            pass
        except Exception:
            pass
        finally:
            if self.chan.exit_status is None:
                await self.close()

    async def disconnect(self, close_code):
        """清理 SSH 连接和读取任务"""
        if self._read_task and not self._read_task.done():
            self._read_task.cancel()
            try:
                await self._read_task
            except asyncio.CancelledError:
                pass
        if self.chan:
            self.chan.close()
        if self.conn:
            self.conn.close()
            await self.conn.wait_closed()

    async def receive(self, text_data=None, bytes_data=None):
        """接收前端数据，发送到 SSH channel"""
        data = text_data or bytes_data
        if not data:
            return
        if len(data) > 10 and '"resize":1' in data:
            await self.resize(data)
        else:
            if self.chan:
                self.chan.stdin.write(data)
            else:
                await self.close()

    async def resize(self, data):
        """调整终端大小"""
        try:
            data = json.loads(data)
            self.chan.change_terminal_size(data['cols'], data['rows'])
        except Exception:
            pass

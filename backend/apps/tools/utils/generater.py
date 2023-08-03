import ast
import random
import socket
import struct
import string
import mimesis
import binascii
from typing import Any


class Random():
    def __init__(self, scope: dict) -> None:
        self.scope = scope

    """
    格式化前端返回数据，转为数组对象
    """

    def rand_base(self, keyword):
        keyword = self.scope.get(keyword)
        return ast.literal_eval(keyword)

    def rand_int(self, keyword):
        keyword = self.rand_base(keyword)
        return random.randint(keyword[0], keyword[1])

    """
    随机生成字符串
    """

    def rand_str(self, keyword):
        keyword = self.rand_base(keyword)
        length = random.randint(keyword[0], keyword[1])
        # 生成包含大小写字母和数字的所有字符集合
        characters = string.ascii_letters + string.digits
        # 从字符集合中随机选取length个字符，并拼接成字符串
        return ''.join(random.choices(characters, k=length))

    """
    随机生成16进制格式字符串
    """

    def rand_hex(self, keyword):
        byte_string = self.rand_str(keyword).encode('utf-8')
        hex_string = binascii.hexlify(byte_string).decode('utf-8')
        hex_string_with_spaces = ' '.join(
            hex_string[i:i+2] for i in range(0, len(hex_string), 2))
        return hex_string_with_spaces

    def rand_ip(self, keyword):
        keyword = self.rand_base(keyword)
        return socket.inet_ntoa(struct.pack('>I', random.randint(keyword[0], keyword[1])))

    def rand_mac(self, keyword):
        keyword = self.rand_base(keyword)
        mac_parts = [random.randint(keyword[0], keyword[1]) for _ in range(6)]
        mac_address = ':'.join(map(lambda x: "%02x" % x, mac_parts))
        return mac_address

    def rand_choice(self, keyword):
        keyword = self.rand_base(keyword)
        return random.choice(keyword)


def generate_rule(k: str, *args, **kwargs):
    """生成规则"""
    rules = []
    rand = Random(scope=kwargs)
    template = string.Template(k)
    keyword = rand.rand_base('id')
    for i in range(keyword[0], keyword[1]):
        rule = template.substitute(
            id=i,
            symbol=rand.rand_choice('symbol'),
            symbol1=rand.rand_choice('symbol'),
            symbol2=rand.rand_choice('symbol'),
            symbol3=rand.rand_choice('symbol'),
            symbol4=rand.rand_choice('symbol'),
            symbol5=rand.rand_choice('symbol'),
            int=rand.rand_int('int'),
            int1=rand.rand_int('int'),
            int2=rand.rand_int('int'),
            int3=rand.rand_int('int'),
            int4=rand.rand_int('int'),
            int5=rand.rand_int('int'),
            str=rand.rand_str('str'),
            str1=rand.rand_str('str'),
            str2=rand.rand_str('str'),
            str3=rand.rand_str('str'),
            str4=rand.rand_str('str'),
            str5=rand.rand_str('str'),
            hex=rand.rand_hex('hex'),
            hex1=rand.rand_hex('hex'),
            hex2=rand.rand_hex('hex'),
            hex3=rand.rand_hex('hex'),
            hex4=rand.rand_hex('hex'),
            hex5=rand.rand_hex('hex'),
            sip=rand.rand_ip('ip'),
            dip=rand.rand_ip('ip'),
            sport=rand.rand_int('port'),
            dport=rand.rand_int('port'),
            smask=rand.rand_int('mask'),
            dmask=rand.rand_int('mask'),
            smac=rand.rand_mac('mac'), 
            dmac=rand.rand_mac('mac'), 
            proto=rand.rand_choice('proto'),
            direc=rand.rand_choice('direc'),
            offset=rand.rand_int('offset'),     
            action=rand.rand_choice('action'), 
            regex=rand.rand_choice('regex'),
            meta=rand.rand_choice('meta'),
        ) + '\n'
        rules.append(rule)
    return ''.join(rules)

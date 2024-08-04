# -*- coding: utf-8 -*-


from scapy.all import *
from scapy.layers.inet import Ether, IP, TCP, UDP
from scapy.layers.inet6 import IPv6
from pathlib import Path
import time


class PcapDecode:
    def __init__(self):
        # 获取当前文件的绝对路径
        file_dir = Path(__file__).resolve().parent

        self.ETHER_DICT = self.load_protocol_file(
            file_dir / './protocol/ETHER')
        self.IP_DICT = self.load_protocol_file(file_dir / './protocol/IP')
        self.PORT_DICT = self.load_protocol_file(file_dir / './protocol/PORT')
        self.TCP_DICT = self.load_protocol_file(file_dir / './protocol/TCP')
        self.UDP_DICT = self.load_protocol_file(file_dir / './protocol/UDP')

    def load_protocol_file(self, file_path):
        protocol_dict = dict()
        with open(file_path, 'r', encoding='utf-8') as f:
            lines = f.readlines()
        for line in lines:
            key, value = line.strip('\r\n').split(':')
            protocol_dict[int(key)] = value
        return protocol_dict

    # 解析以太网层协议
    def ether_decode(self, p):
        data = {
            'time': time.strftime(
                '%Y-%m-%d %H:%M:%S', time.localtime(int(p.time))),
            'sip': None,
            'sport': None,
            'dip': None,
            'dport': None,
            'proto': None,
            'length': len(corrupt_bytes(p)),
            'info': p.summary()
        }
        if p.haslayer(Ether):
            data = self.ip_decode(p, data)
        return data

    # 解析IP层协议
    def ip_decode(self, p, data):
        if p.haslayer(IP):  # 2048:Internet IP (IPv4)
            ip = p.getlayer(IP)
            data['sip'] = ip.src
            data['dip'] = ip.dst
            if p.haslayer(TCP):  # 6:TCP
                data = self.tcp_decode(p, ip, data)
            elif p.haslayer(UDP):  # 17:UDP
                data = self.udp_decode(p, ip, data)
            else:
                if ip.proto in self.IP_DICT:
                    data['proto'] = self.IP_DICT[ip.proto]
                else:
                    data['proto'] = 'IPv4'
        elif p.haslayer(IPv6):  # 34525:IPv6
            ipv6 = p.getlayer(IPv6)
            if p.haslayer(TCP):  # 6:TCP
                data = self.tcp_decode(p, ipv6, data)
            elif p.haslayer(UDP):  # 17:UDP
                data = self.udp_decode(p, ipv6, data)
            else:
                if ipv6.nh in self.IP_DICT:
                    data['proto'] = self.IP_DICT[ipv6.nh]
                else:
                    data['proto'] = 'IPv6'
        else:
            if p.type in self.ETHER_DICT:
                data['proto'] = self.ETHER_DICT[p.type]
            else:
                data['proto'] = hex(p.type)
        return data

    # 解析TCP层协议
    def tcp_decode(self, p, ip, data):
        tcp = p.getlayer(TCP)
        data['sport'] = ip.sport
        data['dport'] = ip.dport
        if tcp.dport in self.PORT_DICT:
            data['proto'] = self.PORT_DICT[tcp.dport]
        elif tcp.sport in self.PORT_DICT:
            data['proto'] = self.PORT_DICT[tcp.sport]
        elif tcp.dport in self.TCP_DICT:
            data['proto'] = self.TCP_DICT[tcp.dport]
        elif tcp.sport in self.TCP_DICT:
            data['proto'] = self.TCP_DICT[tcp.sport]
        else:
            data['proto'] = "TCP"
        return data

    # 解析UDP层协议
    def udp_decode(self, p, ip, data):
        udp = p.getlayer(UDP)
        data['sport'] = ip.sport
        data['dport'] = ip.dport
        if udp.dport in self.PORT_DICT:
            data['proto'] = self.PORT_DICT[udp.dport]
        elif udp.sport in self.PORT_DICT:
            data['proto'] = self.PORT_DICT[udp.sport]
        elif udp.dport in self.UDP_DICT:
            data['proto'] = self.UDP_DICT[udp.dport]
        elif udp.sport in self.UDP_DICT:
            data['proto'] = self.UDP_DICT[udp.sport]
        else:
            data['proto'] = "UDP"
        return data

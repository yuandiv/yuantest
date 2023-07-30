import random
import socket
import struct
import string
import binascii

"""
随机生成字符串
"""
def generate_random_string(length=random.randint(3,10)):
    # 生成包含大小写字母和数字的所有字符集合
    characters = string.ascii_letters + string.digits
    # 从字符集合中随机选取length个字符，并拼接成字符串
    return  ''.join(random.choices(characters,k=length))

"""
随机生成16进制格式字符串
"""
def generate_random_string_16(length=random.randint(3,10)):
    byte_string = generate_random_string().encode('utf-8')
    hex_string = binascii.hexlify(byte_string).decode('utf-8')
    hex_string_with_spaces = ''.join(hex_string[i:i+2] for i in range(0,len(hex_string),2))
    return hex_string_with_spaces


"""
随机生成精简五元组
"""
def generate_jingjian_5tup():
    sip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    dip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    sport = random.randint(1,65535)
    dport = random.randint(1,65535)
    proto = random.choice(['ip','tcp','udp'])
    direc = random.choice(['->','<>'])
    return '%s %s %s %s %s %s msg("%s");\n' %(proto,sip,sport,direc,dip,dport,generate_random_string())

"""
随机生成模糊五元组
"""
def generate_mohu_5tup():
    sip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    dip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    sport = random.randint(1,65535)
    dport = random.randint(1,65535)
    proto = random.choice(['ip','tcp','udp'])
    direc = random.choice(['->','<>'])
    smark = random.randint(25,31)
    dmark = random.randint(25,31)
    return random.choice([
        '%s %s %s %s %s/%s %s msg("%s");\n' %(proto,sip,sport,direc,dip,dmark,dport,generate_random_string()),
        '%s %s/%s %s %s %s %s msg("%s");\n' %(proto,sip,smark,sport,direc,dip,dport,generate_random_string()),
        '%s %s/%s %s %s %s/%s %s msg("%s");\n' %(proto,sip,smark,sport,direc,dip,dmark,dport,generate_random_string())
    ])

"""
随机生成关键字规则
"""
def generate_keyword_5tup():
    keywords_string_ip = [
        'tftp.filename'
    ]
    keywords_string_tcp=[
        'tls.version.c'
    ]
    keywords_string_upd=[
        'tftp.mode'
    ]
    keywords_number_ip = [
        'tftp.filesize'
    ]
    keywords_number_tcp=[
        'bgp.msg_type'
    ]
    keywords_number_udp=[
        'bgp.version'
    ]
    pianyi = random.randint(0,15)
    keywords_string_fudong = ['^','*^']
    keywords_string_guding = ['==','!=']
    keywords_number_guanxi = ['<','<=','==','!=','>','>=']

    sip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    dip = socket.inet_ntoa(struct.pack('>I',random.randint(1,0xffffffff)))
    direc = random.choice(['->','<>'])
    actions = random.choice(["report()","package_dump(0,0)","report();packet_dump(0,0)"])
    rule_ip_body = random.choice([
        '%s %s%s "%s"'%(random.choice([random.choice(keywords_string_ip)]),[pianyi],random.choice(keywords_string_guding),generate_random_string()),
        '%s %s "%s"'%(random.choice([random.choice(keywords_string_ip)]),random.choice(keywords_string_fudong),generate_random_string()),
        '%s %s %s'%(random.choice([random.choice(keywords_number_ip)]),random.choice(keywords_number_guanxi),random.randint(1,9999)),
    ])

    rule_tcp_body = random.choice([
        '%s %s%s "%s"'%(random.choice([random.choice(keywords_string_tcp)]),[pianyi],random.choice(keywords_string_guding),generate_random_string()),
        '%s %s "%s"'%(random.choice([random.choice(keywords_string_tcp)]),random.choice(keywords_string_fudong),generate_random_string()),
        '%s %s %s'%(random.choice([random.choice(keywords_number_tcp)]),random.choice(keywords_number_guanxi),random.randint(1,9999)),
    ])

    rule_udp_body = random.choice([
        '%s %s%s "%s"'%(random.choice([random.choice(keywords_string_upd)]),[pianyi],random.choice(keywords_string_guding),generate_random_string()),
        '%s %s "%s"'%(random.choice([random.choice(keywords_string_upd)]),random.choice(keywords_string_fudong),generate_random_string()),
        '%s %s %s'%(random.choice([random.choice(keywords_number_udp)]),random.choice(keywords_number_guanxi),random.randint(1,9999)),
    ])

    return random.choice([
        'ip %s any %s %s any %s; msg("%s");\n'%(sip,direc,dip,rule_ip_body,generate_random_string()),
        'tcp %s any %s %s any %s; msg("%s");\n'%(sip,direc,dip,rule_tcp_body,generate_random_string()),
        'udp %s any %s %s any %s; msg("%s");\n'%(sip,direc,dip,rule_udp_body,generate_random_string()),

        'ip %s any %s %s any %s; %s; msg("%s");\n'%(sip,direc,dip,rule_ip_body,actions,generate_random_string()),
        'tcp %s any %s %s any %s; %s; msg("%s");\n'%(sip,direc,dip,rule_tcp_body,actions,generate_random_string()),
        'udp %s any %s %s any %s; %s; msg("%s");\n'%(sip,direc,dip,rule_udp_body,actions,generate_random_string()),
    ])

def generate_rule(k: str, *args, **kwargs):
    """生成规则"""
    rules = []
    for i in range(1,1000):
        rules.append(generate_mohu_5tup())
    return ''.join(rules)
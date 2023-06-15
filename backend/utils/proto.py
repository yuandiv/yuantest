
def get_proto_name(proto):
    proto_dict = {
        "x509cer": "x509",
        "ssl_tls": "ssl",
        "dcerpc_bind": "dcerpc",
        "smb_login": "smb",
        "net_login": "net"
    }
    if proto in proto_dict.keys():
        proto = proto_dict[proto]
    return proto

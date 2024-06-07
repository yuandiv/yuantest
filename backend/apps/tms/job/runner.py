import os
import yaml
import ansible


# def create_inventory(hosts):
#     """ 创建一个动态的inventory文件 """
#     inventory = "[test_hosts]\n"
#     for host in hosts:
#         inventory += f"{host['name']} ansible_host={host['ip']
#                                                     } ansible_user={host['user']}\n"
#     with open("inventory.ini", "w") as f:
#         f.write(inventory)


# def write_playbook(hosts, test_commands):
#     """ 将 playbook 写入到 YAML 文件 """
#     playbook = [
#         {
#             'hosts': 'test_hosts',
#             'gather_facts': 'no',
#             'tasks': [
#                 {
#                     'name': f'Execute test script on {host["name"]}',
#                     'command': test_commands[host['name']]
#                 } for host in hosts
#             ]
#         }
#     ]

#     with open('playbook.yml', 'w') as f:
#         yaml.dump(playbook, f)


# def run_playbook():
#     # 定义你的主机列表
#     hosts = [
#         {'name': 'host1', 'ip': '192.168.1.101', 'user': 'user1'},
#         {'name': 'host2', 'ip': '192.168.1.102', 'user': 'user2'}
#     ]

#     # 创建inventory文件
#     create_inventory(hosts)

#     # 执行的命令或脚本
#     test_commands = {
#         'host1': 'echo "Running test on host1"',
#         'host2': 'echo "Running test on host2"'
#     }

#     # 写入 Playbook
#     write_playbook(hosts, test_commands)

#     # 运行playbook
#     r = ansible_runner.run(
#         private_data_dir='.',  # 使用当前目录存放临时文件
#         inventory='./inventory.ini',
#         playbook='playbook.yml'  # 指定 playbook 文件的路径
#     )
#     print(f"Playbook run: {'successful' if r.rc == 0 else 'failed'}")
#     print("STDOUT:", r.stdout.read())


# if __name__ == '__main__':
#     run_playbook()

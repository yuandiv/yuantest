from apps.tms.models import TestCase, Module, Product
from django.core.wsgi import get_wsgi_application
import os
import yaml
import ansible


def create_inventory(hosts):
    """ 创建一个动态的inventory文件 """
    inventory = "[test_hosts]\n"
    for host in hosts:
        inventory += f"{host['name']} ansible_host={host['ip']
                                                    } ansible_user={host['user']}\n"
    with open("inventory.ini", "w") as f:
        f.write(inventory)


def write_playbook(hosts, test_commands):
    """ 将 playbook 写入到 YAML 文件 """
    playbook = [
        {
            'hosts': 'test_hosts',
            'gather_facts': 'no',
            'tasks': [
                {
                    'name': f'Execute test script on {host["name"]}',
                    'command': test_commands[host['name']]
                } for host in hosts
            ]
        }
    ]

    with open('playbook.yml', 'w') as f:
        yaml.dump(playbook, f)


def run_playbook():
    # 定义你的主机列表
    hosts = [
        {'name': 'host1', 'ip': '192.168.1.101', 'user': 'user1'},
        {'name': 'host2', 'ip': '192.168.1.102', 'user': 'user2'}
    ]

    # 创建inventory文件
    create_inventory(hosts)

    # 执行的命令或脚本
    test_commands = {
        'host1': 'echo "Running test on host1"',
        'host2': 'echo "Running test on host2"'
    }

    # 写入 Playbook
    write_playbook(hosts, test_commands)

    # 运行playbook
    # r = ansible_runner.run(
    #     private_data_dir='.',  # 使用当前目录存放临时文件
    #     inventory='./inventory.ini',
    #     playbook='playbook.yml'  # 指定 playbook 文件的路径
    # )
    # print(f"Playbook run: {'successful' if r.rc == 0 else 'failed'}")
    # print("STDOUT:", r.stdout.read())


def ensure_directory(path):
    if not os.path.exists(path):
        os.makedirs(path)


def write_script_to_file(filename, content):
    with open(filename, 'w') as file:
        file.write(content)


def get_full_path_for_module(module):
    path = []
    current_module = module
    while current_module:
        path.append(current_module.name)
        current_module = current_module.parent_module
    return os.path.join(*reversed(path))


def main():
    testcases = TestCase.objects.filter(name__in=['test_002', 'test_003'])
    for testcase in testcases:
        # 获取父级产品和模块
        product = testcase.product
        module = testcase.module

        # 创建产品、模块和测试用例的路径
        product_path = os.path.join(product.name)
        module_path = os.path.join(
            product_path, get_full_path_for_module(module))
        testcase_path = os.path.join(module_path, testcase.name)

        # 确保目录存在
        ensure_directory(product_path)
        ensure_directory(module_path)
        ensure_directory(testcase_path)

        # 写入各自的.py文件
        write_script_to_file(os.path.join(
            product_path, f"{product.name}.py"), product.script or "# Empty script\n")
        write_script_to_file(os.path.join(
            module_path, f"{module.name}.py"), module.script or "# Empty script\n")
        write_script_to_file(os.path.join(
            testcase_path, f"{testcase.name}.py"), testcase.script or "# Empty script\n")


if __name__ == "__main__":
    main()

from collections import defaultdict


def distribute_cases_by_order(testcases):
    """初始化待执行用例，将用例按序编排"""
    result_dict = defaultdict(list)
    for testcase in testcases:
        key, *values = testcase.split('_')
        result_dict[key].extend(values)
    return [(key, values) for key, values in result_dict.items()]


def distribute_cases_to_node(nodes, test_cases):
    """  
    使用轮询策略将测试用例分配给主机  

    :param nodes: 节点列表，包含地址、用户名、密码等信息  
    :param test_cases: 待执行的自动化测试用例列表  
    :return: 一个字典，其中键是包含主机信息的元组，值是一个分配给该主机的测试用例列表  
    """
    # 初始化一个字典来存储结果
    result = {(host['address'], host['username'], host['password']): []
              for host in nodes}

    # 使用轮询策略分配测试用例
    for i, test_case in enumerate(test_cases):
        # 计算当前应该分配到哪台主机
        host_index = i % len(nodes)
        # 获取主机信息
        host_info = (nodes[host_index]['address'],
                     nodes[host_index]['username'],
                     nodes[host_index]['password'])
        # 将测试用例添加到对应主机的列表中
        result[host_info].append(test_case)
    print(f'result:{result}')
    return result

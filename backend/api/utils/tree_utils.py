def list2tree(index, data, children='children', parent='parent', id='id', tcs='tcs', pts='pts'):
    nodes = []
    for x in data:
        if (x[parent] == index):
            x[children] = x[tcs] + x[pts] + list2tree(x[id], data)
            nodes.append(x)
    return nodes

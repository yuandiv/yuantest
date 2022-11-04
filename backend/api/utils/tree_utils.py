def list2tree(index, data, children='children', parent='parent', id='id', deep=False):
    nodes = []
    for x in data:
        if (x[parent] == index):
            if (not deep):
                x[children] = list2tree(x[id], data)
            else:
                x[children] += list2tree(x[id], data)
            nodes.append(x)
    return nodes

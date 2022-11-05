def list2tree(index, data, children='children', parent='parent', id='id', deep=False):
    if (deep):
        return list2deepTree(index=index, data=data, children=children, parent=parent, id=id)
    else:
        return list2simpleTree(index=index, data=data, children=children, parent=parent, id=id)


def list2simpleTree(index, data, children='children', parent='parent', id='id'):
    nodes = []
    for x in data:
        if (x[parent] == index):
            x[children] = list2simpleTree(x[id], data)
            nodes.append(x)
    return nodes


def list2deepTree(index, data, children='children', parent='parent', id='id'):
    nodes = []
    for x in data:
        if (x[parent] == index):
            x[children] = x[children] + list2deepTree(x[id], data)
            nodes.append(x)
    return nodes

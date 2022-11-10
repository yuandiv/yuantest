def list2tree(index, data, children='children', parent='parent', tcs='tcs', pts='pts', id='id', showproto=False, showcase=False):
    nodes = []
    for x in data:
        if (x[parent] == index):
            if (showcase and showproto):
                x[children] = x[tcs] + x[pts] + \
                    list2tree(x[id], data, showcase=True, showproto=True)
            elif (showcase and not showproto):
                x[children] = x[tcs] + \
                    list2tree(x[id], data, showcase=True)
            elif (showproto and not showcase):
                x[children] = x[pts] + \
                    list2tree(x[id], data, showproto=True)
            else:
                x[children] = list2tree(x[id], data)
            if ((not showcase) or (showcase and x[tcs])):
                nodes.append(x)
    return nodes

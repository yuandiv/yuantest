def list2tree(index,data,children='children',parent='parent',id='id'):
    nodes = []
    for x in data:
        if(x[parent]==index):
            x[children]= x[children] + list2tree(x[id],data)
            nodes.append(x)
    return nodes
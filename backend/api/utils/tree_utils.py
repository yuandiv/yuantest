def list2tree(index,dict_list,sub_field='children',pid_field='parent',id_field='id'):
    sub = []
    for x in dict_list:
        if(x[pid_field]==index):
            x[sub_field]=list2tree(x[id_field],dict_list)
            sub.append(x)
    return sub

def testcase2tree(index,dict_list,sub_field='children',pid_field='parent',id_field='id'):
    sub = []
    for x in dict_list:
        if(x[pid_field]==index):
            x[sub_field]=list2tree(x[id_field],dict_list)
            sub.append(x)
    return sub
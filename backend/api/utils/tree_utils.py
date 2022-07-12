def list_to_tree(index,dict_list,sub_field='children',pid_field='parent',id_field='id'):
    sub = []
    for x in dict_list:
        if(x[pid_field]==index):
            x[sub_field]=list_to_tree(x[id_field],dict_list)
            sub.append(x)
    return sub
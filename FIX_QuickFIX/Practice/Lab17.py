part = "E2\tF\t1\t4\t4\t6\t25\t"
end = "E3\t4\t4\t\t4\t0\t25\t"
line = end
fields = line.split("\t")
print(len(fields))
if len(fields) == 8:
    (exec_id, exec_type, ord_status,
     last, total, leaves, average, text) = fields
    last_qty = int(last) if last else None
    cum_qty = int(total)
    leaves_qty = int(leaves)
    print(exec_id, last_qty, cum_qty, leaves_qty)
else:
    print("check columns")

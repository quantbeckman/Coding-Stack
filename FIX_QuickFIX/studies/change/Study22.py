rows = [{55: "ABC", 207: "XNYS"},
        {55: "ABC", 207: "XNAS"}]
print(len({(r[55], r[207]) for r in rows}))

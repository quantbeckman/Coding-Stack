rows = [{55: "ABC", 207: "XNYS"},
        {55: "ABC", 207: "XNAS"}]
print(len({r[55] for r in rows}))

from wire import sample, S

def valid(raw):
    parts = raw.split(S, 2)
    if len(parts) != 3 or parts[0] != b"8=FIX.4.4":
        return False
    field, tail = parts[1:]
    if not field.startswith(b"9=") or not field[2:].isdigit():
        return False
    body, trailer = tail[:-7], tail[-7:]
    expected = b"10=%03d" % (sum(raw[:-7]) % 256) + S
    return (body.startswith(b"35=") and body.endswith(S)
            and field[2:] == str(len(body)).encode("ascii")
            and trailer == expected)

print(valid(sample))
print(valid(sample.replace(b"25.05", b"25.04")))
print(valid(sample[:-1]))

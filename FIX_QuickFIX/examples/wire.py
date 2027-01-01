S = b"\x01"
def encode(body):
    size = str(len(body)).encode("ascii")
    raw = b"8=FIX.4.4" + S + b"9=" + size + S + body
    return raw + b"10=%03d" % (sum(raw) % 256) + S

body = (b"35=D|49=DESK|56=SIM|34=2|52=20250102-14:30:00|"
        b"11=C1|55=ABC|54=1|60=20250102-14:30:00|"
        b"38=100|40=2|44=25.05|59=0|").replace(b"|", S)
sample = encode(body)
if __name__ == "__main__":
    print(sample.replace(S, b"|").decode("ascii"))

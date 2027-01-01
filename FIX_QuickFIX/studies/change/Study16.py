msg = {34: "7", 43: "Y"}
if int(msg[34]) < 10:
    replay = msg.get(43) == "Y"
    print("review replay" if replay else "out of turn")

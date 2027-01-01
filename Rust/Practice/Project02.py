from pathlib import Path
import ctypes as c

file = Path(__file__).with_name("libbill.so")
lib = c.CDLL(str(file.resolve()))
extra = lib.qb_extra
extra.argtypes = [c.c_uint16,c.c_uint32,c.c_uint32]
extra.restype = c.c_int64

if __name__ == "__main__":
    print(extra(6, 104, 101))
    print(extra(6, 104, 106))

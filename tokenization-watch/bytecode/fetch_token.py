"""Download what the other scripts read: the token's three implementations, their linked libraries, and every log and transaction of the token proxy."""
import json, os
import bs
from rpc import rpc
from analyze import disasm, split_meta
TOKEN = "0x252739487c1fa66eaeae7ced41d6358ab2a6bca9"
os.makedirs("code", exist_ok=True)
logs = bs.pages(f"/addresses/{TOKEN}/logs"); json.dump(logs, open("token_logs.json", "w"))
txs = bs.pages(f"/addresses/{TOKEN}/transactions"); json.dump(txs, open("token_txs.json", "w"))
# TargetSet(address) events on the proxy give the implementation history
targets = [(l["block_number"], "0x" + l["data"][-40:]) for l in sorted(logs, key=lambda l: l["block_number"])
           if l["topics"][0].startswith("0xf1b1e874")]
for i, (block, addr) in enumerate(targets, 1):
    code = rpc("eth_getCode", [addr, "latest"])["result"]
    open(f"code/impl{i}.hex", "w").write(code)
    body, _ = split_meta(bytes.fromhex(code[2:]))
    # a linked library shows up as a 20-byte constant that has code of its own
    for arg in {a for _, op, a in disasm(body) if op == 0x73 and a[:6] != b"\0" * 6}:
        if True:
            lib = rpc("eth_getCode", ["0x" + arg.hex(), "latest"])["result"]
            if lib != "0x":
                open(f"code/lib{i}.hex", "w").write(lib)
                print(f"implementation {i}: {addr} from block {block}, library 0x{arg.hex()}")
print(len(logs), "logs,", len(txs), "transactions")

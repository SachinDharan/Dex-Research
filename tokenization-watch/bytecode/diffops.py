import sys, difflib
from analyze import disasm, split_meta
NAMES={0x00:"STOP",0x01:"ADD",0x02:"MUL",0x03:"SUB",0x04:"DIV",0x06:"MOD",0x0a:"EXP",0x10:"LT",0x11:"GT",0x14:"EQ",0x15:"ISZERO",0x16:"AND",0x17:"OR",0x19:"NOT",0x1b:"SHL",0x1c:"SHR",0x20:"SHA3",0x33:"CALLER",0x34:"CALLVALUE",0x35:"CALLDATALOAD",0x36:"CALLDATASIZE",0x37:"CALLDATACOPY",0x39:"CODECOPY",0x3b:"EXTCODESIZE",0x3d:"RETURNDATASIZE",0x3e:"RETURNDATACOPY",0x50:"POP",0x51:"MLOAD",0x52:"MSTORE",0x53:"MSTORE8",0x54:"SLOAD",0x55:"SSTORE",0x56:"JUMP",0x57:"JUMPI",0x5a:"GAS",0x5b:"JUMPDEST",0xf1:"CALL",0xf3:"RETURN",0xf4:"DELEGATECALL",0xfa:"STATICCALL",0xfd:"REVERT",0xfe:"INVALID",0xff:"SELFDESTRUCT",0x30:"ADDRESS"}
def nm(op):
    if 0x60<=op<=0x7f: return f"PUSH{op-0x5f}"
    if 0x80<=op<=0x8f: return f"DUP{op-0x7f}"
    if 0x90<=op<=0x9f: return f"SWAP{op-0x8f}"
    if 0xa0<=op<=0xa4: return f"LOG{op-0xa0}"
    return NAMES.get(op,hex(op))
def norm(path):
    body,_=split_meta(bytes.fromhex(open(path).read().strip()[2:]))
    ops=disasm(body); dests={pc for pc,op,_ in ops if op==0x5b}
    out=[]
    for pc,op,arg in ops:
        # jump targets shift when code moves, so replace them with a placeholder
        if op==0x61 and int.from_bytes(arg,"big") in dests: out.append("PUSH2 <dest>")
        else: out.append(nm(op)+(" "+arg.hex() if arg else ""))
    return ops,out
if __name__=="__main__":
    (oa,a),(ob,b)=norm(sys.argv[1]),norm(sys.argv[2])
    sm=difflib.SequenceMatcher(None,a,b,autojunk=False)
    print("ops",len(a),len(b),"similarity %.4f"%sm.ratio())
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag=="equal": continue
        print(f"--- {tag} a[pc {oa[i1][0] if i1<len(oa) else 'end'}] {i2-i1} ops / b[pc {ob[j1][0] if j1<len(ob) else 'end'}] {j2-j1} ops")
        if "-v" in sys.argv:
            for x in a[i1:i2][:40]: print("   -",x)
            for x in b[j1:j2][:40]: print("   +",x)

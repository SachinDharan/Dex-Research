// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant REGISTRY_SERVICE = 4;
    uint256 public constant WALLET_MANAGER = 32;
    uint256 public constant COMPLIANCE_SERVICE = 8;
    uint256 public constant UNUSED_1 = 16;
    uint256 public constant TOKEN_ISSUER = 512;
    uint256 public constant PARTITIONS_MANAGER = 128;
    uint256 public constant LOCK_MANAGER = 64;
    uint256 public constant DS_TOKEN = 2;
    uint256 public constant WALLET_REGISTRAR = 1024;
    uint256 public constant TRUST_SERVICE = 1;
    uint256 public constant COMPLIANCE_CONFIGURATION_SERVICE = 256;
    
    mapping(bytes32 => bytes32) storage_map_u;
    bytes32 store_w;
    bytes32 isOwneri;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 isOwnerh;
    mapping(bytes32 => bytes32) storage_map_ac;
    bool public initialized;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    bool public isOwner;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 isOwnerg;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Locked(address, uint256, uint256, string, uint256);
    event HolderLocked(string, uint256, uint256, string, uint256);
    event Unlocked(address, uint256, uint256, string, uint256);
    event InvestorFullyLocked(string);
    event InvestorFullyUnlocked(string);
    event HolderUnlocked(string, uint256, uint256, string, uint256);
    event DSServiceSet(uint256, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xa26ec138
    /// @custom:signature   Unresolved_a26ec138(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a26ec138(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(!arg0 > 0x0100000000);
        require(!arg3 > 0x0100000000);
        var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(arg1 > 0);
        require(!arg4);
        require(arg4 > block.timestamp);
        var_f = 0x02;
        require(address(msg.sender) == (address(storage_map_b[var_f])));
        var_f = 0x01;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_h = msg.sender;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).Unresolved_44276733(var_h); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_h = msg.sender;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).Unresolved_44276733(var_h); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_f = var_f;
        require(var_a.length < 0x20, "Too many locks for this investor");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Too many locks for this investor");
        require(storage_map_c[var_n] < 0x1e, "Too many locks for this investor");
        var_a = 0x80 + var_a;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_f = storage_map_c[var_n];
        storage_map_b[var_f] = var_a.length;
        storage_map_d[var_f] = var_c;
        uint256 var_f = keccak256(var_f) + 0x02;
        require(0x1f < (var_s));
        storage_map_e[var_f] = 0x01 + (var_s + (var_s));
        require(!var_s);
        require(!((0x20 + (var_t)) + (var_u)) > (0x20 + (var_t)));
        require(!(keccak256(var_f) + ((0x1f + (((0x0100 * (!bytes1(storage_map_e[var_f]))) - 0x01) & (storage_map_e[var_f]) / 0x02)) / 0x20)) > keccak256(var_f));
        storage_map_f[var_f] = var_v;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_c[var_n] = storage_map_c[var_n] + 0x01;
        require(!bytes1(var_a.length));
        require(!bytes1(var_a.length));
        emit HolderLocked(arg2, (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, arg1, (0x20 + ((var_a.length + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (bytes1(var_a.length)))) - var_a, arg4, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_aa), var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_ae));
        emit HolderLocked(arg2, (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, arg1, (0x20 + ((var_a.length + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (bytes1(var_a.length)))) - var_a, arg4, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_aa), var_a.length);
        require(!arg4, "Release time is in the past");
    }
    
    /// @custom:selector    0x0e5324be
    /// @custom:signature   getDSService(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getDSService(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        return address(storage_map_g[var_a]);
    }
    
    /// @custom:selector    0xee07ff03
    /// @custom:signature   Unresolved_ee07ff03(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ee07ff03(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_h[var_h], "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_i = arg1;
        var_a = 0x20 + (var_a + (0x20 * (((storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02), "Index is greater than the number of locks");
        var_i = 0x02 + keccak256(var_i);
        require((var_a + 0x20) + (storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02) > (0x20 + (var_a + 0x20)), "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_i = arg1;
        require(!(bytes1(var_a.length)), "Index is greater than the number of locks");
        return abi.encodePacked(storage_map_k[var_i], (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, storage_map_j[var_i], storage_map_l[var_i], var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_r));
        return abi.encodePacked(storage_map_k[var_i], (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, storage_map_j[var_i], storage_map_l[var_i], var_a.length);
    }
    
    /// @custom:selector    0x429a172d
    /// @custom:signature   Unresolved_429a172d(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_429a172d(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = arg1;
        require(!(bytes1(var_a.length)), "Index is greater than the number of locks");
        require(!(storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        var_e = keccak256(var_e) + 0x02;
        require(((0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) + 0x20) + (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + ((0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) + 0x20)), "Index is greater than the number of locks");
        emit HolderUnlocked(storage_map_p[var_e], 0x80, storage_map_m[var_e], (0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) - var_a, storage_map_n[var_e], var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_s), (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_q[var_m], "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        var_a = var_a + (0x20 + (((0x1f + (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02)) / 0x20) * 0x20));
        require(!(((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02), "Index is greater than the number of locks");
        var_e = 0x02 + keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02) > (0x20 + (0x20 + var_a)), "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        var_a = 0x80 + var_a;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = arg1;
        storage_map_m[var_e] = var_a.length;
        storage_map_s[var_e] = var_c;
        var_e = keccak256(var_e) + 0x02;
        require(0x1f < (var_x), "Index is greater than the number of locks");
        storage_map_o[var_e] = 0x01 + (var_x + (var_x));
        require(!(var_x), "Index is greater than the number of locks");
        require(!((0x20 + (var_y)) + (var_z) > (0x20 + (var_y))), "Index is greater than the number of locks");
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_o[var_e]))) - 0x01) & (storage_map_o[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Index is greater than the number of locks");
        storage_map_n[var_e] = var_aa;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        storage_map_m[var_e] = 0;
        storage_map_s[var_e] = 0;
        storage_map_o[var_e] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_o[var_e]))) - 0x01) & (storage_map_o[var_e]) / 0x02), "Index is greater than the number of locks");
        storage_map_t[var_e] = 0;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        storage_map_q[var_m] = storage_map_q[var_m] - 0x01;
        return 0x01;
        storage_map_q[var_m] = storage_map_q[var_m] - 0x01;
        return 0x01;
        if (!(storage_map_o[var_e] & (((!storage_map_o[var_e]) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02) {
            require(!(storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        }
    }
    
    /// @custom:selector    0xc0a0bde8
    /// @custom:signature   Unresolved_c0a0bde8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c0a0bde8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(!arg2 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x02;
        require(address(msg.sender) == (address(storage_map_m[var_e])));
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(address(arg0));
        var_e = 0x04;
        var_g = address(arg0);
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_8f35a75e(var_g); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_a.length > 0x0100000000);
        require(!((var_a + var_a.length) + 0x20) > (var_a + ret0.length));
        require(!((var_a + ret0.length) < (var_j + ((var_a + var_a.length) + 0x20))) | (var_j > 0x0100000000));
        require(!0 < (var_l));
        require(!bytes1(var_l));
        var_a = 0x20 + (var_j + (0x20 + var_a) - (bytes1(var_j)));
        require(arg1 > 0);
        require(!arg3);
        require(arg3 > block.timestamp);
        var_e = 0x02;
        require(address(msg.sender) == (address(storage_map_m[var_e])));
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_p = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_p); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_p = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_p); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(var_a.length < 0x20, "Too many locks for this investor");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Too many locks for this investor");
        require(storage_map_u[var_v] < 0x1e, "Too many locks for this investor");
        var_a = 0x80 + var_a;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_e = storage_map_u[var_v];
        storage_map_m[var_e] = var_a.length;
        storage_map_s[var_e] = var_c;
        uint256 var_e = keccak256(var_e) + 0x02;
        require(0x1f < (var_aa));
        storage_map_o[var_e] = 0x01 + (var_aa + (var_aa));
        require(!var_aa);
        require(!((0x20 + (var_ab)) + (var_ac)) > (0x20 + (var_ab)));
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_o[var_e]))) - 0x01) & (storage_map_o[var_e]) / 0x02)) / 0x20)) > keccak256(var_e));
        storage_map_n[var_e] = var_ad;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_u[var_v] = storage_map_u[var_v] + 0x01;
        require(!bytes1(var_a.length));
        require(!bytes1(var_a.length));
        emit HolderLocked(0, (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, arg1, (0x20 + ((var_a.length + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (bytes1(var_a.length)))) - var_a, arg3, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_ai), var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_am));
        require(!bytes1(var_a.length));
        emit Locked(address(arg0), 0, arg1, (0x20 + (0x20 + (0x20 + var_a))) - var_a, arg3, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_an));
        emit Locked(address(arg0), 0, arg1, (0x20 + (0x20 + (0x20 + var_a))) - var_a, arg3, var_a.length);
        require(!arg3, "Release time is in the past");
    }
    
    /// @custom:selector    0x8db5998b
    /// @custom:signature   Unresolved_8db5998b(uint256 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_8db5998b(uint256 arg0, uint64 arg1) public payable returns (uint256) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(uint64(arg1) > 0);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!bytes1(storage_map_h[var_h]));
        return 0;
        var_i = 0x02;
        uint256 var_k = (0x20 + (0x04 + var_a)) - (0x04 + var_a);
        require(!bytes1(var_a.length));
        require(address(storage_map_j[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_j[var_i]).balanceOfInvestor(var_k); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(storage_map_h[var_h], "SafeMath: addition overflow");
        require(!(0 < storage_map_h[var_h]), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        uint256 var_i = 0;
        require(!(storage_map_l[var_i]), "SafeMath: addition overflow");
        require(!(storage_map_l[var_i] > (uint64(arg1))), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_i = 0;
        require(!((storage_map_j[var_i] + 0) < 0), "SafeMath: addition overflow");
        if (storage_map_l[var_i]) {
        }
        var_a = 0x40 + var_a;
        require(!(var_a.length > var_a.length), "                              ");
        require(!(bytes1(var_a.length)), "                              ");
        return var_a.length - var_a.length;
        return var_a.length;
        require(address(storage_map_j[var_i]).code.length);
    }
    
    /// @custom:selector    0x540dcbf8
    /// @custom:signature   Unresolved_540dcbf8(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_540dcbf8(uint256 arg0) public view returns (uint256) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return storage_map_h[var_h];
        return storage_map_h[var_h];
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.sender == (address(isOwner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        emit OwnershipTransferred(address(isOwner), address(arg0));
        isOwner = (address(arg0)) | (uint96(isOwner));
    }
    
    /// @custom:selector    0x39b459c3
    /// @custom:signature   Unresolved_39b459c3(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_39b459c3(uint256 arg0) public view returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return !(!bytes1(storage_map_h[var_h]));
        return !(!bytes1(storage_map_h[var_h]));
    }
    
    /// @custom:selector    0x082af7c0
    /// @custom:signature   setDSService(uint256 arg0, address arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setDSService(uint256 arg0, address arg1) public payable returns (bool) {
        var_a = 0x01;
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        address var_e = msg.sender;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_d.length) == (bytes1(var_d.length)), "Insufficient trust level");
        var_a = var_a;
        uint256 var_a = arg0;
        storage_map_g[var_a] = (address(arg1)) | (uint96(storage_map_g[var_a]));
        emit DSServiceSet(arg0, address(arg1));
        return 0x01;
    }
    
    /// @custom:selector    0x14b8333c
    /// @custom:signature   Unresolved_14b8333c(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_14b8333c(uint256 arg0) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(var_a.length < 0x20, "Investor is already locked");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Investor is already locked");
        require(!(bytes1(storage_map_q[var_m])), "Investor is already locked");
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_q[var_m] = 0x01 | (uint248(storage_map_q[var_m]));
        require(!bytes1(var_a.length));
        emit InvestorFullyLocked(0x20, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_o));
        return 0x01;
        emit InvestorFullyLocked(0x01, var_a.length);
        return 0x01;
    }
    
    /// @custom:selector    0xc958fc0a
    /// @custom:signature   Unresolved_c958fc0a(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c958fc0a(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(!arg0 > 0x0100000000);
        require(!arg3 > 0x0100000000);
        var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(arg1 > 0);
        require(!arg4);
        require(arg4 > block.timestamp);
        var_f = 0x02;
        require(address(msg.sender) == (address(storage_map_b[var_f])));
        var_f = 0x01;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_h = msg.sender;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).Unresolved_44276733(var_h); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_h = msg.sender;
        require(address(storage_map_b[var_f]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_f]).Unresolved_44276733(var_h); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_f = var_f;
        require(var_a.length < 0x20, "Too many locks for this investor");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Too many locks for this investor");
        require(storage_map_c[var_n] < 0x1e, "Too many locks for this investor");
        var_a = 0x80 + var_a;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_f = storage_map_c[var_n];
        storage_map_b[var_f] = var_a.length;
        storage_map_d[var_f] = var_c;
        uint256 var_f = keccak256(var_f) + 0x02;
        require(0x1f < (var_s));
        storage_map_e[var_f] = 0x01 + (var_s + (var_s));
        require(!var_s);
        require(!((0x20 + (var_t)) + (var_u)) > (0x20 + (var_t)));
        require(!(keccak256(var_f) + ((0x1f + (((0x0100 * (!bytes1(storage_map_e[var_f]))) - 0x01) & (storage_map_e[var_f]) / 0x02)) / 0x20)) > keccak256(var_f));
        storage_map_f[var_f] = var_v;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_c[var_n] = storage_map_c[var_n] + 0x01;
        require(!bytes1(var_a.length));
        require(!bytes1(var_a.length));
        emit HolderLocked(arg2, (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, arg1, (0x20 + ((var_a.length + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (bytes1(var_a.length)))) - var_a, arg4, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_aa), var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_ae));
        emit HolderLocked(arg2, (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, arg1, (0x20 + ((var_a.length + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (bytes1(var_a.length)))) - var_a, arg4, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_aa), var_a.length);
        require(!arg4, "Release time is in the past");
    }
    
    /// @custom:selector    0xe59c267d
    /// @custom:signature   Unresolved_e59c267d(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e59c267d(uint256 arg0) public view returns (uint256) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return storage_map_h[var_h];
        return storage_map_h[var_h];
    }
    
    /// @custom:selector    0x0d8e6e2c
    /// @custom:signature   getVersion() public view returns (bytes memory)
    function getVersion() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_w));
        if (!store_w) {
            var_c = 0x02;
            if ((0x20 + var_a) + (0x20 * store_w) > (0x20 + (0x20 + var_a))) {
                if (!0 < (var_a.length * 0x20)) {
                    return abi.encodePacked(0x20, var_a.length);
                }
            }
        }
    }
    
    /// @custom:selector    0xc708789f
    /// @custom:signature   getTransferableTokens(address arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function getTransferableTokens(address arg0, uint64 arg1) public payable returns (uint256) {
        var_a = 0x04;
        address var_d = address(arg0);
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_e = 0x20 + (var_f + (0x20 + var_e) - (bytes1(var_f)));
        require(uint64(arg1) > 0);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!bytes1(storage_map_y[var_p]));
        return 0;
        var_a = 0x02;
        uint256 var_q = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).balanceOfInvestor(var_q); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(storage_map_y[var_p], "SafeMath: addition overflow");
        require(!(0 < storage_map_y[var_p]), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        uint256 var_a = 0;
        require(!(storage_map_z[var_a]), "SafeMath: addition overflow");
        require(!(storage_map_z[var_a] > (uint64(arg1))), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_a = 0;
        require(!((storage_map_g[var_a] + 0) < 0), "SafeMath: addition overflow");
        if (storage_map_z[var_a]) {
        }
        var_e = 0x40 + var_e;
        require(!(var_e.length > var_e.length), "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        return var_e.length - var_e.length;
        return var_e.length;
        require(address(storage_map_g[var_a]).code.length);
    }
    
    /// @custom:selector    0xbfa56a96
    /// @custom:signature   removeLockRecord(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function removeLockRecord(address arg0, uint256 arg1) public payable returns (bool) {
        var_a = 0x01;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_d = msg.sender;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_44276733(var_d); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_d = msg.sender;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_44276733(var_d); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_e.length) == (bytes1(var_e.length)), "Insufficient trust level");
        var_a = var_a;
        require(address(arg0));
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_h + ((var_e + var_e.length) + 0x20))) | (var_h > 0x0100000000));
        require(!0 < (var_j));
        require(!bytes1(var_j));
        var_e = 0x20 + (var_h + (0x20 + var_e) - (bytes1(var_h)));
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = arg1;
        require(!(((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a]) / 0x02));
        var_a = keccak256(var_a) + 0x02;
        require((0x20 + (0x20 + (0x20 + (0x20 + var_e)))) + (((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a]) / 0x02) > (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_e))))));
        emit Unlocked(address(arg0), storage_map_ab[var_a], storage_map_g[var_a], (0x20 + (0x20 + (0x20 + var_e))) - var_e, storage_map_z[var_a], (((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a])) / 0x02);
        var_a = 0x01;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_y = msg.sender;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).getRole(var_y); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_y = msg.sender;
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).getRole(var_y); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_e.length) == (bytes1(var_e.length)), "Insufficient trust level");
        var_a = var_a;
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = arg1;
        require(!(bytes1(var_e.length)), "Index is greater than the number of locks");
        require(!(storage_map_aa[var_a] & (((!bytes1(storage_map_aa[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_aa[var_a] & (((!bytes1(storage_map_aa[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        var_a = keccak256(var_a) + 0x02;
        require(((0x20 + ((var_e.length + (var_e + 0xa0)) - (bytes1(var_e.length)))) + 0x20) + (storage_map_aa[var_a] & (((!bytes1(storage_map_aa[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + ((0x20 + ((var_e.length + (var_e + 0xa0)) - (bytes1(var_e.length)))) + 0x20)), "Index is greater than the number of locks");
        emit HolderUnlocked(storage_map_ab[var_a], 0x80, storage_map_g[var_a], (0x20 + ((var_e.length + (var_e + 0xa0)) - (bytes1(var_e.length)))) - var_e, storage_map_z[var_a], var_e.length, (~((0x0100 ** (0x20 - (bytes1(var_e.length)))) - 0x01)) & (var_ac), (storage_map_aa[var_a] & (((!bytes1(storage_map_aa[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_ac[var_r], "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = storage_map_ac[var_r] - 0x01;
        var_e = var_e + (0x20 + (((0x1f + (((0x0100 * (!bytes1(storage_map_ad[var_a]))) - 0x01) & (storage_map_ad[var_a]) / 0x02)) / 0x20) * 0x20));
        require(!(((0x0100 * (!bytes1(storage_map_ad[var_a]))) - 0x01) & (storage_map_ad[var_a]) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_ad[var_a]))) - 0x01) & (storage_map_ad[var_a]) / 0x02), "Index is greater than the number of locks");
        var_a = 0x02 + keccak256(var_a);
        require((0x20 + var_e) + (((0x0100 * (!bytes1(storage_map_ad[var_a]))) - 0x01) & (storage_map_ad[var_a]) / 0x02) > (0x20 + (0x20 + var_e)), "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = storage_map_ac[var_r] - 0x01;
        var_e = 0x80 + var_e;
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = arg1;
        storage_map_g[var_a] = var_e.length;
        storage_map_ae[var_a] = var_n;
        var_a = keccak256(var_a) + 0x02;
        require(0x1f < (var_af), "Index is greater than the number of locks");
        storage_map_aa[var_a] = 0x01 + (var_af + (var_af));
        require(!(var_af), "Index is greater than the number of locks");
        require(!((0x20 + (var_ag)) + (var_ah) > (0x20 + (var_ag))), "Index is greater than the number of locks");
        require(!(keccak256(var_a) + ((0x1f + (((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a]) / 0x02)) / 0x20) > keccak256(var_a)), "Index is greater than the number of locks");
        storage_map_z[var_a] = var_ai;
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = storage_map_ac[var_r] - 0x01;
        storage_map_g[var_a] = 0;
        storage_map_ae[var_a] = 0;
        storage_map_aa[var_a] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_aa[var_a]))) - 0x01) & (storage_map_aa[var_a]) / 0x02), "Index is greater than the number of locks");
        storage_map_af[var_a] = 0;
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        storage_map_ac[var_r] = storage_map_ac[var_r] - 0x01;
        return 0;
        storage_map_ac[var_r] = storage_map_ac[var_r] - 0x01;
        return 0;
        if (!(storage_map_aa[var_a] & (((!storage_map_aa[var_a]) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02) {
            require(!(storage_map_aa[var_a] & (((!bytes1(storage_map_aa[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.sender == (address(isOwner)), "Ownable: caller is not the owner");
        emit OwnershipTransferred(address(isOwner), 0);
        isOwner = uint96(isOwner);
    }
    
    /// @custom:selector    0x8bfcc2f1
    /// @custom:signature   Unresolved_8bfcc2f1(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8bfcc2f1(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = arg1;
        require(!(bytes1(var_a.length)), "Index is greater than the number of locks");
        require(!(storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Index is greater than the number of locks");
        var_e = keccak256(var_e) + 0x02;
        require(((0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) + 0x20) + (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + ((0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) + 0x20)), "Index is greater than the number of locks");
        emit HolderUnlocked(storage_map_p[var_e], 0x80, storage_map_m[var_e], (0x20 + ((var_a.length + (var_a + 0xa0)) - (bytes1(var_a.length)))) - var_a, storage_map_n[var_e], var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_s), (storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_q[var_m], "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        var_a = var_a + (0x20 + (((0x1f + (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02)) / 0x20) * 0x20));
        require(!(((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02), "Index is greater than the number of locks");
        var_e = 0x02 + keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_r[var_e]))) - 0x01) & (storage_map_r[var_e]) / 0x02) > (0x20 + (0x20 + var_a)), "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        var_a = 0x80 + var_a;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = arg1;
        storage_map_m[var_e] = var_a.length;
        storage_map_s[var_e] = var_c;
        var_e = keccak256(var_e) + 0x02;
        require(0x1f < (var_x), "Index is greater than the number of locks");
        storage_map_o[var_e] = 0x01 + (var_x + (var_x));
        require(!(var_x), "Index is greater than the number of locks");
        require(!((0x20 + (var_y)) + (var_z) > (0x20 + (var_y))), "Index is greater than the number of locks");
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_o[var_e]))) - 0x01) & (storage_map_o[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Index is greater than the number of locks");
        storage_map_n[var_e] = var_aa;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_e = storage_map_q[var_m] - 0x01;
        storage_map_m[var_e] = 0;
        storage_map_s[var_e] = 0;
        storage_map_o[var_e] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_o[var_e]))) - 0x01) & (storage_map_o[var_e]) / 0x02), "Index is greater than the number of locks");
        storage_map_t[var_e] = 0;
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        storage_map_q[var_m] = storage_map_q[var_m] - 0x01;
        return 0x01;
        storage_map_q[var_m] = storage_map_q[var_m] - 0x01;
        return 0x01;
        if (!(storage_map_o[var_e] & (((!storage_map_o[var_e]) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02) {
            require(!(storage_map_o[var_e] & (((!bytes1(storage_map_o[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        }
    }
    
    /// @custom:selector    0xfda6260f
    /// @custom:signature   Unresolved_fda6260f(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fda6260f(uint256 arg0) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x01;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        address var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_a.length) == (bytes1(var_a.length)));
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).MASTER(); // staticcall
        require(!ret0.length < 0x20);
        var_g = msg.sender;
        require(address(storage_map_m[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_a.length) == (bytes1(var_a.length)), "Insufficient trust level");
        var_e = var_e;
        require(var_a.length < 0x20, "Investor is not locked");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Investor is not locked");
        require(bytes1(storage_map_q[var_m]), "Investor is not locked");
        require(var_a.length < 0x20, "Investor is not locked");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Investor is not locked");
        storage_map_q[var_m] = uint248(storage_map_q[var_m]);
        require(!var_a.length, "Investor is not locked");
        require(!(bytes1(var_a.length)), "Investor is not locked");
        emit InvestorFullyUnlocked(0x20, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_p));
        return 0x01;
        emit InvestorFullyUnlocked(0x01, var_a.length);
        return 0x01;
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public payable
    function initialize() public payable {
        require(!(bytes1(initialized / 0x010000000000000000000000000000000000000000)), "Contract instance has already been initialized");
        require(address(isOwnerg), "Must be initialized from proxy");
        store_w = store_w + 0x01;
        isOwnerh = 0x02;
        store_w = store_w + 0x01;
        isOwneri = 0x03;
        isOwner = msg.sender | (uint96(isOwner));
        emit OwnershipTransferred(0, address(msg.sender | (uint96(isOwner))));
        store_w = store_w + 0x01;
        isOwneri = 0x03;
        store_w = 0x01 + store_w;
        isOwneri = 0x02;
        initialized = 0x010000000000000000000000000000000000000000 | (uint248(initialized));
    }
    
    /// @custom:selector    0xdf034586
    /// @custom:signature   lockCount(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function lockCount(address arg0) public payable returns (uint256) {
        require(address(arg0));
        var_a = 0x04;
        address var_d = address(arg0);
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_e = 0x20 + (var_f + (0x20 + var_e) - (bytes1(var_f)));
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return storage_map_y[var_p];
        return storage_map_y[var_p];
    }
    
    /// @custom:selector    0x8e7b50cd
    /// @custom:signature   Unresolved_8e7b50cd(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8e7b50cd(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_h[var_h], "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_i = arg1;
        var_a = 0x20 + (var_a + (0x20 * (((storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02), "Index is greater than the number of locks");
        var_i = 0x02 + keccak256(var_i);
        require((var_a + 0x20) + (storage_map_i[var_i] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_i[var_i])))) / 0x02) > (0x20 + (var_a + 0x20)), "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_a.length < 0x20, "Index is greater than the number of locks");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_i = arg1;
        require(!(bytes1(var_a.length)), "Index is greater than the number of locks");
        return abi.encodePacked(storage_map_k[var_i], (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, storage_map_j[var_i], storage_map_l[var_i], var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_r));
        return abi.encodePacked(storage_map_k[var_i], (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, storage_map_j[var_i], storage_map_l[var_i], var_a.length);
    }
    
    /// @custom:selector    0xab90cc87
    /// @custom:signature   Unresolved_ab90cc87(uint256 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_ab90cc87(uint256 arg0, uint64 arg1) public payable returns (uint256) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(uint64(arg1) > 0);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!bytes1(storage_map_h[var_h]));
        return 0;
        var_i = 0x02;
        uint256 var_k = (0x20 + (0x04 + var_a)) - (0x04 + var_a);
        require(!bytes1(var_a.length));
        require(address(storage_map_j[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_j[var_i]).balanceOfInvestor(var_k); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(storage_map_h[var_h], "SafeMath: addition overflow");
        require(!(0 < storage_map_h[var_h]), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        uint256 var_i = 0;
        require(!(storage_map_l[var_i]), "SafeMath: addition overflow");
        require(!(storage_map_l[var_i] > (uint64(arg1))), "SafeMath: addition overflow");
        require(var_a.length < 0x20, "SafeMath: addition overflow");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_i = 0;
        require(!((storage_map_j[var_i] + 0) < 0), "SafeMath: addition overflow");
        if (storage_map_l[var_i]) {
        }
        var_a = 0x40 + var_a;
        require(!(var_a.length > var_a.length), "                              ");
        require(!(bytes1(var_a.length)), "                              ");
        return var_a.length - var_a.length;
        return var_a.length;
        require(address(storage_map_j[var_i]).code.length);
    }
    
    /// @custom:selector    0xb2520a7c
    /// @custom:signature   lockInfo(address arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function lockInfo(address arg0, uint256 arg1) public payable returns (bytes memory) {
        require(address(arg0));
        var_a = 0x04;
        address var_d = address(arg0);
        require(address(storage_map_g[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_g[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(ret0.length < 0x20), "Index is greater than the number of locks");
        require(!(var_e.length > 0x0100000000), "Index is greater than the number of locks");
        require(!(((var_e + var_e.length) + 0x20) > (var_e + ret0.length)), "Index is greater than the number of locks");
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20)) | (var_f > 0x0100000000)), "Index is greater than the number of locks");
        require(!(0 < (var_h)), "Index is greater than the number of locks");
        require(!(bytes1(var_h)), "Index is greater than the number of locks");
        var_e = 0x20 + (var_f + (0x20 + var_e) - (bytes1(var_f)));
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(arg1 < storage_map_y[var_p], "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = arg1;
        var_e = 0x20 + (var_e + (0x20 * (((storage_map_ad[var_a] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_ad[var_a])))) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_ad[var_a] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_ad[var_a])))) / 0x02), "Index is greater than the number of locks");
        require(0x1f < (storage_map_ad[var_a] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_ad[var_a])))) / 0x02), "Index is greater than the number of locks");
        var_a = 0x02 + keccak256(var_a);
        require((var_e + 0x20) + (storage_map_ad[var_a] & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0x0100 * (!bytes1(storage_map_ad[var_a])))) / 0x02) > (0x20 + (var_e + 0x20)), "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        require(var_e.length < 0x20, "Index is greater than the number of locks");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Index is greater than the number of locks");
        var_a = arg1;
        require(!(bytes1(var_e.length)), "Index is greater than the number of locks");
        return abi.encodePacked(storage_map_ab[var_a], (0x20 + (0x20 + (0x20 + (0x20 + var_e)))) - var_e, storage_map_g[var_a], storage_map_z[var_a], var_e.length, (~((0x0100 ** (0x20 - (bytes1(var_e.length)))) - 0x01)) & (var_x));
        return abi.encodePacked(storage_map_ab[var_a], (0x20 + (0x20 + (0x20 + (0x20 + var_e)))) - var_e, storage_map_g[var_a], storage_map_z[var_a], var_e.length);
    }
}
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
    uint256 public constant ISSUER = 2;
    uint256 public constant NONE = 0;
    uint256 public constant EXCHANGE = 4;
    uint256 public constant MASTER = 1;
    
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_h;
    address store_b;
    bytes32 store_i;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bool public initialized;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event DSTrustServiceRoleAdded(address, uint8, address);
    event DSTrustServiceRoleRemoved(address, uint8, address);
    
    /// @custom:selector    0xe7692ee5
    /// @custom:signature   setServiceOwner(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setServiceOwner(address arg0) public payable returns (bool) {
        address var_a = msg.sender;
        require(0x01 == (bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        var_a = address(store_b);
        require(!(bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(!0, "No direct role-to-role change");
        var_a = address(store_b);
        storage_map_a[var_a] = 0 | (uint248(storage_map_a[var_a]));
        require(bytes1(storage_map_a[var_a]));
        emit DSTrustServiceRoleRemoved(address(store_b), bytes1(storage_map_a[var_a]), msg.sender);
        require(0x01);
        store_b = (address(arg0)) | (uint96(store_b));
        var_a = address(arg0);
        require(!bytes1(storage_map_a[var_a]));
        require(!0x01);
        var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        require(bytes1(storage_map_a[var_a]));
        emit DSTrustServiceRoleRemoved(address(arg0), bytes1(storage_map_a[var_a]), msg.sender);
        require(0x01);
        return 0x01;
        require(!(bytes1(storage_map_a[var_a])), "No direct role-to-role change");
    }
    
    /// @custom:selector    0x571c3e60
    /// @custom:signature   setRole(address arg0, uint8 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function setRole(address arg0, uint8 arg1) public payable returns (bool) {
        address var_a = msg.sender;
        require(0x01 == (bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(0x01 == (bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(0x02 == (bytes1(arg1)), "No direct role-to-role change");
        require(0x02 == (bytes1(arg1)), "No direct role-to-role change");
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(!(bytes1(arg1)), "No direct role-to-role change");
        var_a = address(arg0);
        storage_map_a[var_a] = (bytes1(arg1)) | (uint248(storage_map_a[var_a]));
        require(bytes1(storage_map_a[var_a]));
        emit DSTrustServiceRoleRemoved(address(arg0), bytes1(storage_map_a[var_a]), msg.sender);
        return 0x01;
        emit DSTrustServiceRoleAdded(address(arg0), bytes1(arg1), msg.sender);
        return 0x01;
    }
    
    /// @custom:selector    0x34bbf344
    /// @custom:signature   getEntityByResource(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getEntityByResource(address arg0) public view returns (bytes memory) {
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * (((storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_c + 0x20)));
        require(!bytes1(var_c.length));
        return abi.encodePacked(0x20, var_c.length, (~((0x0100 ** (0x20 - (bytes1(var_c.length)))) - 0x01)) & (var_h));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x44276733
    /// @custom:signature   getRole(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRole(address arg0) public view returns (bool) {
        address var_a = address(arg0);
        return bytes1(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x4762155d
    /// @custom:signature   removeRole(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeRole(address arg0) public payable returns (bool) {
        address var_a = msg.sender;
        require(0x01 == (bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(0x01 == (bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]) == 0x02, "No direct role-to-role change");
        require(bytes1(storage_map_a[var_a]) == 0x02, "No direct role-to-role change");
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), "No direct role-to-role change");
        require(!0, "No direct role-to-role change");
        var_a = address(arg0);
        storage_map_a[var_a] = 0 | (uint248(storage_map_a[var_a]));
        require(bytes1(storage_map_a[var_a]));
        emit DSTrustServiceRoleRemoved(address(arg0), bytes1(storage_map_a[var_a]), msg.sender);
        return 0x01;
        emit DSTrustServiceRoleAdded(address(arg0), 0, msg.sender);
        return 0x01;
    }
    
    /// @custom:selector    0xe6833863
    /// @custom:signature   isResourceOwner(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function isResourceOwner(address arg0, address arg1) public view returns (bool) {
        uint256 var_b = var_b + 0x20;
        address var_c = address(arg0);
        require(!(storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_c = keccak256(var_c);
        require((0x40 + var_b) + (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (0x40 + var_b)));
        var_b = (0x40 + var_b) + (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_g) == (keccak256(var_h)));
        var_c = address(arg1);
        require(!(((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02));
        var_c = keccak256(var_c);
        require((0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) > (0x20 + (0x20 + var_b)));
        var_b = (0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02);
        var_c = address(arg0);
        require(!(((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02));
        var_c = keccak256(var_c);
        require((0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) > (0x20 + (0x20 + var_b)));
        var_b = (0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02);
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        var_b = (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) + (0x20 + var_b);
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        return !(keccak256(var_g) == (keccak256(var_h)));
    }
    
    /// @custom:selector    0x50545d2f
    /// @custom:signature   Unresolved_50545d2f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_50545d2f(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0x0100000000);
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator already exists");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator already exists");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator already exists");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity operator already exists");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity operator already exists");
        var_e = keccak256(var_e);
        require((0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (0x40 + var_a)), "Entity operator already exists");
        var_a = (0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_c) == (keccak256(var_i)), "Entity operator already exists");
        var_e = keccak256(var_e);
        require(0x1f < var_a.length);
        storage_map_d[var_e] = 0x01 + (var_a.length + var_a.length);
        require(!var_a.length);
        require(!((var_a + 0x20) + var_a.length) > (var_a + 0x20));
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20)) > keccak256(var_e));
        var_a = var_a + 0x20;
        var_e = msg.sender;
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_e = keccak256(var_e);
        require((var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_a + 0x40)));
        var_a = (var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_c) == (keccak256(var_i)));
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a.length + (0x20 + var_a);
        var_e = address(msg.sender);
        require(!(((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02));
        var_e = keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02) > (0x20 + (0x20 + var_a)));
        require(keccak256(var_c) == (keccak256(var_c)));
        var_e = address(arg1);
        if (!(storage_map_d[var_e] & (((!storage_map_d[var_e]) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02) {
            require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        }
    }
    
    /// @custom:selector    0xb7fb6bd5
    /// @custom:signature   Unresolved_b7fb6bd5(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b7fb6bd5(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity already exists");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity already exists");
        require(var_a.length < 0x20, "Entity already exists");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Entity already exists");
        require(address(storage_map_e[var_j]) == 0, "Entity already exists");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity owner already exists");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity owner already exists");
        var_e = keccak256(var_e);
        require((0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (0x40 + var_a)), "Entity owner already exists");
        var_a = (0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_c) == (keccak256(var_o)), "Entity owner already exists");
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_e[var_j] = (address(arg1)) | (uint96(storage_map_e[var_j]));
        var_e = keccak256(var_e);
        require(0x1f < var_a.length);
        storage_map_d[var_e] = 0x01 + (var_a.length + var_a.length);
        require(!var_a.length);
        require(!((var_a + 0x20) + var_a.length) > (var_a + 0x20));
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20)) > keccak256(var_e));
    }
    
    /// @custom:selector    0x0d8e6e2c
    /// @custom:signature   getVersion() public view returns (bytes memory)
    function getVersion() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_g));
        if (!store_g) {
            var_c = 0x02;
            if ((0x20 + var_a) + (0x20 * store_g) > (0x20 + (0x20 + var_a))) {
                if (!0 < (var_a.length * 0x20)) {
                    return abi.encodePacked(0x20, var_a.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x2a0bacc6
    /// @custom:signature   getEntityByOperator(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getEntityByOperator(address arg0) public view returns (bytes memory) {
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * (((storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_c + 0x20)));
        require(!bytes1(var_c.length));
        return abi.encodePacked(0x20, var_c.length, (~((0x0100 ** (0x20 - (bytes1(var_c.length)))) - 0x01)) & (var_h));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0xad545eca
    /// @custom:signature   Unresolved_ad545eca(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ad545eca(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0x0100000000);
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity resource doesn't exist");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity resource doesn't exist");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity resource doesn't exist");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity resource doesn't exist");
        var_e = keccak256(var_e);
        require((var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_a + 0x40)), "Entity resource doesn't exist");
        var_a = (var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(!(!(keccak256(var_c)) == (keccak256(var_i))), "Entity resource doesn't exist");
        require(var_a.length < 0x20, "Entity resource doesn't exist");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Entity resource doesn't exist");
        var_a = var_a.length + (0x20 + var_a);
        var_e = address(arg1);
        require(!(((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity resource doesn't exist");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity resource doesn't exist");
        var_e = keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02) > (0x20 + (0x20 + var_a)), "Entity resource doesn't exist");
        require(keccak256(var_c) == (keccak256(var_c)), "Entity resource doesn't exist");
        var_e = address(arg1);
        storage_map_d[var_e] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity resource doesn't exist");
        var_e = keccak256(var_e);
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Entity resource doesn't exist");
        require(!(keccak256(var_c) == (keccak256(var_i))), "Entity resource doesn't exist");
    }
    
    /// @custom:selector    0x335eb2cd
    /// @custom:signature   Unresolved_335eb2cd(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_335eb2cd(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0x0100000000);
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator doesn't exist");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator doesn't exist");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity operator doesn't exist");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity operator doesn't exist");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity operator doesn't exist");
        var_e = keccak256(var_e);
        require((var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_a + 0x40)), "Entity operator doesn't exist");
        var_a = (var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(!(!(keccak256(var_c)) == (keccak256(var_i))), "Entity operator doesn't exist");
        require(var_a.length < 0x20, "Entity operator doesn't exist");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Entity operator doesn't exist");
        var_a = var_a.length + (0x20 + var_a);
        var_e = address(arg1);
        require(!(((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity operator doesn't exist");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity operator doesn't exist");
        var_e = keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02) > (0x20 + (0x20 + var_a)), "Entity operator doesn't exist");
        require(keccak256(var_c) == (keccak256(var_c)), "Entity operator doesn't exist");
        var_e = address(arg1);
        storage_map_d[var_e] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity operator doesn't exist");
        var_e = keccak256(var_e);
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Entity operator doesn't exist");
        require(!(keccak256(var_c) == (keccak256(var_i))), "Entity operator doesn't exist");
        var_a = var_a + 0x20;
        var_e = msg.sender;
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_e = keccak256(var_e);
        require((var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_a + 0x40)));
        var_a = (var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_c) == (keccak256(var_i)));
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a.length + (0x20 + var_a);
        var_e = address(msg.sender);
        require(!(((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02));
        var_e = keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02) > (0x20 + (0x20 + var_a)));
        require(keccak256(var_c) == (keccak256(var_c)));
        var_e = address(arg1);
        if (!(storage_map_d[var_e] & (((!storage_map_d[var_e]) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02) {
            require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        }
    }
    
    /// @custom:selector    0x6b4ef495
    /// @custom:signature   Unresolved_6b4ef495(uint256 arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6b4ef495(uint256 arg0, address arg1, address arg2) public payable {
        require(!arg0 > 0x0100000000);
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity owner doesn't exist");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity owner doesn't exist");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity owner doesn't exist");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity owner doesn't exist");
        var_e = keccak256(var_e);
        require((var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_a + 0x40)), "Entity owner doesn't exist");
        var_a = (var_a + 0x40) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(!(!(keccak256(var_c)) == (keccak256(var_i))), "Entity owner doesn't exist");
        require(var_a.length < 0x20, "Entity owner doesn't exist");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Entity owner doesn't exist");
        var_a = var_a.length + (0x20 + var_a);
        var_e = address(arg1);
        require(!(((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity owner doesn't exist");
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity owner doesn't exist");
        var_e = keccak256(var_e);
        require((0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02) > (0x20 + (0x20 + var_a)), "Entity owner doesn't exist");
        var_a = (0x20 + var_a) + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02);
        require(keccak256(var_c) == (keccak256(var_c)), "Entity owner doesn't exist");
        var_e = address(arg1);
        storage_map_d[var_e] = 0;
        require(0x1f < (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02), "Entity owner doesn't exist");
        var_e = keccak256(var_e);
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Entity owner doesn't exist");
        var_e = keccak256(var_e);
        require(0x1f < var_a.length, "Entity owner doesn't exist");
        storage_map_d[var_e] = 0x01 + (var_a.length + var_a.length);
        require(!var_a.length, "Entity owner doesn't exist");
        require(!(((var_a + 0x20) + var_a.length) > (var_a + 0x20)), "Entity owner doesn't exist");
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Entity owner doesn't exist");
        require(!(keccak256(var_c) == (keccak256(var_i))), "Entity owner doesn't exist");
    }
    
    /// @custom:selector    0xd74e87af
    /// @custom:signature   getEntityByOwner(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getEntityByOwner(address arg0) public view returns (bytes memory) {
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * (((storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) + 0x1f) / 0x20)));
        require(!(storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (storage_map_a[var_a] & (((!bytes1(storage_map_a[var_a])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (var_c + 0x20)));
        require(!bytes1(var_c.length));
        return abi.encodePacked(0x20, var_c.length, (~((0x0100 ** (0x20 - (bytes1(var_c.length)))) - 0x01)) & (var_h));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public payable
    function initialize() public payable {
        require(!(bytes1(initialized / 0x010000000000000000000000000000000000000000)), "Contract instance has already been initialized");
        require(address(store_h), "Must be initialized from proxy");
        store_g = store_g + 0x01;
        store_i = 0x02;
        store_g = 0x01 + store_g;
        store_j = 0x02;
        store_b = msg.sender | (uint96(store_b));
        address var_f = msg.sender;
        storage_map_k[var_f] = 0x01 | (uint248(storage_map_k[var_f]));
        initialized = 0x010000000000000000000000000000000000000000 | (uint248(initialized));
    }
    
    /// @custom:selector    0xfd0a9c2b
    /// @custom:signature   isResourceOperator(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function isResourceOperator(address arg0, address arg1) public view returns (bool) {
        uint256 var_b = var_b + 0x20;
        address var_c = address(arg0);
        require(!(storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) / 0x02);
        require(0x1f < (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02));
        var_c = keccak256(var_c);
        require((0x40 + var_b) + (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (0x40 + var_b)));
        var_b = (0x40 + var_b) + (storage_map_c[var_c] & (((!bytes1(storage_map_c[var_c])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_g) == (keccak256(var_h)));
        var_c = address(arg1);
        require(!(((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02));
        var_c = keccak256(var_c);
        require((0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) > (0x20 + (0x20 + var_b)));
        var_b = (0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02);
        var_c = address(arg0);
        require(!(((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c])) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02));
        var_c = keccak256(var_c);
        require((0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) > (0x20 + (0x20 + var_b)));
        var_b = (0x20 + var_b) + (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02);
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        var_b = (((0x0100 * (!bytes1(storage_map_c[var_c]))) - 0x01) & (storage_map_c[var_c]) / 0x02) + (0x20 + var_b);
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        return !(!(keccak256(var_g)) == (keccak256(var_g)));
        return !(keccak256(var_g) == (keccak256(var_h)));
    }
    
    /// @custom:selector    0x0120e355
    /// @custom:signature   Unresolved_0120e355(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0120e355(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        address var_e = msg.sender;
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity resource already exists");
        require(0x01 == (bytes1(storage_map_d[var_e])), "Entity resource already exists");
        require(var_a.length < 0x20, "Entity resource already exists");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Entity resource already exists");
        require(!(address(storage_map_e[var_j]) == 0), "Entity resource already exists");
        var_a = var_a + 0x20;
        var_e = address(arg1);
        require(!(storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity resource already exists");
        require(0x1f < (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02), "Entity resource already exists");
        var_e = keccak256(var_e);
        require((0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02) > (0x20 + (0x40 + var_a)), "Entity resource already exists");
        var_a = (0x40 + var_a) + (storage_map_d[var_e] & (((!bytes1(storage_map_d[var_e])) * 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x02);
        require(keccak256(var_c) == (keccak256(var_l)), "Entity resource already exists");
        var_e = keccak256(var_e);
        require(0x1f < var_a.length, "Entity doesn't exist");
        storage_map_d[var_e] = 0x01 + (var_a.length + var_a.length);
        require(!var_a.length, "Entity doesn't exist");
        require(!(((var_a + 0x20) + var_a.length) > (var_a + 0x20)), "Entity doesn't exist");
        require(!(keccak256(var_e) + ((0x1f + (((0x0100 * (!bytes1(storage_map_d[var_e]))) - 0x01) & (storage_map_d[var_e]) / 0x02)) / 0x20) > keccak256(var_e)), "Entity doesn't exist");
    }
}
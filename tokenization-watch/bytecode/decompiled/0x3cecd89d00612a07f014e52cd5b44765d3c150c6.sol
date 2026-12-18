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
    uint256 public constant ROLE_MASTER = 1;
    uint256 public constant TOKEN_ISSUER = 512;
    uint256 public constant COMPLIANCE_SERVICE = 8;
    uint256 public constant UNUSED_1 = 16;
    uint256 public constant ROLE_ISSUER = 2;
    uint256 public constant TRANSACTION_RELAYER = 4096;
    uint256 public constant ROLE_EXCHANGE = 4;
    uint256 public constant ROLE_NONE = 0;
    uint256 public constant PARTITIONS_MANAGER = 128;
    uint256 public constant LOCK_MANAGER = 64;
    uint256 public constant DS_TOKEN = 2;
    uint256 public constant WALLET_REGISTRAR = 1024;
    uint256 public constant TRUST_SERVICE = 1;
    uint256 public constant COMPLIANCE_CONFIGURATION_SERVICE = 256;
    uint256 public constant OMNIBUS_TBE_CONTROLLER = 2048;
    
    mapping(bytes32 => bytes32) storage_map_e;
    bool public isOwner;
    bool public initialized;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_g;
    bytes32 store_f;
    bytes32 store_d;
    
    event DSServiceSet(uint256, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x501b8d42
    /// @custom:signature   preInternalTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function preInternalTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        var_a = 0x02;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).isPaused(); // staticcall
        require(!ret0.length < 0x20);
        require(!var_d.length);
        var_a = 0x20;
        address var_e = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_face1366(var_e); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_d.length) == (bytes1(var_d.length)));
        var_a = 0x04;
        var_e = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_8f35a75e(var_e); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_d.length > 0x0100000000);
        require(!((var_d + var_d.length) + 0x20) > (var_d + ret0.length));
        require(!((var_d + ret0.length) < (var_f + ((var_d + var_d.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_d = 0x20 + var_d;
        require(var_d.length < 0x20);
        require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_d = var_d.length + (0x20 + var_d);
        require(var_d.length < 0x20);
        require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!(keccak256(var_m)) == (keccak256(var_m)));
        var_d = 0x40 + var_d;
        require(!bytes1(var_d.length));
        return abi.encodePacked(0, (0x20 + (0x20 + var_d)) - var_d, var_d.length);
        return abi.encodePacked(0, (0x20 + (0x20 + var_d)) - var_d, var_d.length, (~((0x0100 ** (0x20 - (bytes1(var_d.length)))) - 0x01)) & (var_v));
        if (var_d.length == (var_d.length)) {
        }
    }
    
    /// @custom:selector    0x36e7081e
    /// @custom:signature   preIssuanceCheck(address arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function preIssuanceCheck(address arg0, uint256 arg1) public payable returns (bytes memory) {
        var_a = 0x20;
        address var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_face1366(var_d); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_e = 0x20 + var_e;
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_e = var_e.length + (0x20 + var_e);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!(keccak256(var_m)) == (keccak256(var_m)));
        var_e = 0x40 + var_e;
        require(!bytes1(var_e.length));
        return abi.encodePacked(0, (0x20 + (0x20 + var_e)) - var_e, var_e.length);
        return abi.encodePacked(0, (0x20 + (0x20 + var_e)) - var_e, var_e.length, (~((0x0100 ** (0x20 - (bytes1(var_e.length)))) - 0x01)) & (var_v));
        if (var_e.length == (var_e.length)) {
        }
    }
    
    /// @custom:selector    0x0e5324be
    /// @custom:signature   getDSService(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getDSService(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x20d8dad0
    /// @custom:signature   checkWhitelisted(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkWhitelisted(address arg0) public payable returns (bool) {
        var_a = 0x20;
        address var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_face1366(var_d); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_e = 0x20 + var_e;
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_e = var_e.length + (0x20 + var_e);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_e = var_e.length + (0x20 + var_e);
        return !(keccak256(var_m) == (keccak256(var_m)));
        var_e = var_e.length + (0x20 + var_e);
        return !(keccak256(var_m) == (keccak256(var_m)));
        return !(!(bytes1(var_e.length)) == (bytes1(var_e.length)));
    }
    
    /// @custom:selector    0xf23f8173
    /// @custom:signature   Unresolved_f23f8173(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f23f8173(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bool) {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(!arg2 > 0x0100000000);
        return 0x01;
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
        address var_e = msg.sender;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_d.length) == 0x01, "Insufficient trust level");
        uint256 var_a = arg0;
        storage_map_b[var_a] = (address(arg1)) | (uint96(storage_map_b[var_a]));
        emit DSServiceSet(arg0, address(arg1));
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Insufficient trust level");
        var_a = arg0;
        storage_map_b[var_a] = (address(arg1)) | (uint96(storage_map_b[var_a]));
        emit DSServiceSet(arg0, address(arg1));
        return 0x01;
    }
    
    /// @custom:selector    0xc6946a12
    /// @custom:signature   validateTransfer(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateTransfer(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_b[var_a])))), "This function can only called by the associated token");
        var_a = 0x02;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).isPaused(); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length);
        var_a = 0x02;
        var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_70a08231(var_d); // staticcall
        require(!(ret0.length < 0x20), "                 ");
        require(!(var_e.length < arg2), "                 ");
        uint256 var_e = 0x40 + var_e;
        require(!0x0f, "                 ");
        return 0x01;
        var_j = 0x20;
        require(!var_e.length, "                 ");
        require(!(bytes1(var_e.length)), "                 ");
        var_a = 0x20;
        var_d = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getWalletType(var_d); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x40;
        var_d = address(arg0);
        uint256 var_f = uint64(block.timestamp);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getTransferableTokens(var_d, var_f); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length < arg2);
        var_a = 0x20;
        var_d = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getWalletType(var_d); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_d = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getInvestor(var_d); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_o + ((var_e + var_e.length) + 0x20))) | (var_o > 0x0100000000));
        require(!0 < (var_p));
        require(!bytes1(var_p));
        var_e = var_j + var_e;
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_e = var_e.length + (0x20 + var_e);
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!(keccak256(var_t)) == (keccak256(var_t)));
        var_e = 0x40 + var_e;
        require(!0);
        return 0x01;
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        require(!0);
        return 0x01;
    }
    
    /// @custom:selector    0x2786ff69
    /// @custom:signature   validateIssuance(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateIssuance(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_b[var_a])))), "This function can only called by the associated token");
        var_a = 0x0100;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getAuthorizedSecurities(); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length);
        uint256 var_e = 0x60 + var_e;
        var_h = this.code[6996:7030];
        require(!var_e.length);
        var_a = 0x20;
        address var_j = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_face1366(var_j); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_j = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_8f35a75e(var_j); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(ret0.length < 0x20), "     ");
        require(!(var_e.length > 0x0100000000), "     ");
        require(!(((var_e + var_e.length) + 0x20) > (var_e + ret0.length)), "     ");
        require(!((var_e + ret0.length) < (var_k + ((var_e + var_e.length) + 0x20)) | (var_k > 0x0100000000)), "     ");
        require(!(0 < (var_m)), "     ");
        require(!(bytes1(var_m)), "     ");
        var_e = 0x20 + var_e;
        require(var_e.length < 0x20, "     ");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "     ");
        var_e = var_e.length + (0x20 + var_e);
        require(var_e.length < 0x20, "     ");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "     ");
        require(!(keccak256(var_h) == (keccak256(var_h))), "     ");
        var_e = 0x40 + var_e;
        require(!0, "     ");
        require(!var_e.length, "     ");
        require(!(bytes1(var_e.length)), "     ");
        return 0x01;
        var_e = 0x40 + var_e;
        require(!0x14);
        return 0x01;
        require(bytes1(var_e.length) == (bytes1(var_e.length)));
        require(!0x14);
        return 0x01;
        var_e = 0x40 + var_e;
        require(!0);
        return 0x01;
        var_a = 0x02;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).totalSupply(); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!((arg1 + var_e.length) < var_e.length), "SafeMath: addition overflow");
        var_e = 0x60 + var_e;
        if (!(arg1 + var_e.length) > var_e.length) {
        }
    }
    
    /// @custom:selector    0x2043f773
    /// @custom:signature   validateSeize(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateSeize(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_b[var_a])))), "This function can only called by the associated token");
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        var_d = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_face1366(var_d); // staticcall
        require(!(ret0.length < 0x20), "Target wallet type error");
        require(bytes1(var_e.length) == (bytes1(var_e.length)), "Target wallet type error");
        return 0x01;
    }
    
    /// @custom:selector    0x0d8e6e2c
    /// @custom:signature   getVersion() public view returns (bytes memory)
    function getVersion() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_d));
        if (!store_d) {
            var_c = 0x02;
            if ((0x20 + var_a) + (0x20 * store_d) > (0x20 + (0x20 + var_a))) {
                if (!0 < (var_a.length * 0x20)) {
                    return abi.encodePacked(0x20, var_a.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x1f227b43
    /// @custom:signature   preTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function preTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        var_a = 0x02;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).isPaused(); // staticcall
        require(!ret0.length < 0x20);
        require(!var_d.length);
        var_a = 0x02;
        address var_e = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_70a08231(var_e); // staticcall
        require(!ret0.length < 0x20);
        require(!var_d.length < arg2);
        uint256 var_d = 0x40 + var_d;
        require(!bytes1(var_d.length));
        return abi.encodePacked(0x0f, (0x20 + (0x20 + var_d)) - var_d, var_d.length);
        return abi.encodePacked(0x0f, (0x20 + (0x20 + var_d)) - var_d, var_d.length, (~((0x0100 ** (0x20 - (bytes1(var_d.length)))) - 0x01)) & (var_k));
        var_a = 0x20;
        var_e = address(arg0);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getWalletType(var_e); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_d.length) == (bytes1(var_d.length)));
        var_a = 0x40;
        var_e = address(arg0);
        uint256 var_m = uint64(block.timestamp);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getTransferableTokens(var_e, var_m); // staticcall
        require(!ret0.length < 0x20);
        require(!var_d.length < arg2);
        var_a = 0x20;
        var_e = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getWalletType(var_e); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).PLATFORM(); // staticcall
        require(!ret0.length < 0x20);
        require(bytes1(var_d.length) == (bytes1(var_d.length)));
        var_a = 0x04;
        var_e = address(arg1);
        require(address(storage_map_b[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).getInvestor(var_e); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        if (!ret0.length < 0x20) {
            require(!ret0.length < 0x20);
            require(!var_d.length > 0x0100000000);
            require(!((var_d + var_d.length) + 0x20) > (var_d + ret0.length));
            require(!((var_d + ret0.length) < (var_o + ((var_d + var_d.length) + 0x20))) | (var_o > 0x0100000000));
            require(!0 < (var_n));
            var_d = 0x20 + var_d;
            require(!bytes1(var_n));
            require(var_d.length < 0x20);
            var_d = var_d.length + (0x20 + var_d);
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require(var_d.length < 0x20);
            var_d = var_d.length + (0x20 + var_d);
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
        if (var_d.length == (var_d.length)) {
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.sender == (address(isOwner)), "Ownable: caller is not the owner");
        emit OwnershipTransferred(address(isOwner), 0);
        isOwner = uint96(isOwner);
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public payable
    function initialize() public payable {
        require(!(bytes1(initialized / 0x010000000000000000000000000000000000000000)), "Contract instance has already been initialized");
        require(address(store_f), "Must be initialized from proxy");
        require(address(store_f), "Must be initialized from proxy");
        store_d = store_d + 0x01;
        store_g = 0x06;
        store_d = store_d + 0x01;
        store_g = 0x06;
        isOwner = msg.sender | (uint96(isOwner));
        emit OwnershipTransferred(0, address(msg.sender | (uint96(isOwner))));
        store_d = store_d + 0x01;
        store_g = 0x06;
        store_d = store_d + 0x01;
        store_g = 0x06;
        store_d = 0x01 + store_d;
        store_g = 0x04;
        initialized = 0x010000000000000000000000000000000000000000 | (uint248(initialized));
    }
    
    /// @custom:selector    0x65df0d16
    /// @custom:signature   validateBurn(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function validateBurn(address arg0, uint256 arg1) public view returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_b[var_a])))), "This function can only called by the associated token");
        return 0x01;
    }
}
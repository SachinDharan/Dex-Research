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
    uint256 public constant UNUSED_1 = 16;
    uint256 public constant TOKEN_ISSUER = 512;
    uint256 public constant COMPLIANCE_SERVICE = 8;
    uint256 public constant ROLE_ISSUER = 2;
    uint256 public constant PARTITIONS_MANAGER = 128;
    uint256 public constant ROLE_EXCHANGE = 4;
    uint256 public constant ROLE_NONE = 0;
    uint256 public constant LOCK_MANAGER = 64;
    uint256 public constant DS_TOKEN = 2;
    uint256 public constant TRUST_SERVICE = 1;
    uint256 public constant COMPLIANCE_CONFIGURATION_SERVICE = 256;
    uint256 public constant WALLET_REGISTRAR = 1024;
    uint256 public constant OMNIBUS_TBE_CONTROLLER = 2048;
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_o;
    bytes32 store_m;
    uint256 public getJPInvestorsCount;
    bool public isOwner;
    uint256 public getAccreditedInvestorsCount;
    uint256 public getTotalInvestorsCount;
    bytes32 store_n;
    bool public initialized;
    uint256 public getUSAccreditedInvestorsCount;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_k;
    uint256 public getUSInvestorsCount;
    
    event DSServiceSet(uint256, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x7dadba5a
    /// @custom:signature   setUSInvestorsCount(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setUSInvestorsCount(uint256 arg0) public payable returns (bool) {
        var_a = 0x0800;
        require(address(msg.sender) == (address(storage_map_c[var_a])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        address var_e = msg.sender;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_d.length) == 0x01, "Not authorized");
        getUSInvestorsCount = arg0;
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Not authorized");
        getUSInvestorsCount = arg0;
        return 0x01;
    }
    
    /// @custom:selector    0x501b8d42
    /// @custom:signature   preInternalTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function preInternalTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        uint256 var_b = var_b + 0x0100;
        var_c = this.code[16818:17042];
        var_d = 0x02;
        var_d = 0x04;
        var_d = 0x20;
        require(0x02 < var_b.length);
        var_d = 0x0100;
        require(0x03 < var_b.length);
        var_d = 0x40;
        require(0x04 < var_b.length);
        require(0x05 < var_b.length);
        var_d = 0x0800;
        require(0x06 < var_b.length);
        uint256 var_q = (0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_b))))) - (0x04 + var_b);
        require(!0 < (0x20 * var_b.length));
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_a472dc71(var_q); // delegatecall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x40);
        require(!(var_c) > 0x0100000000);
        require(!((var_b + (var_s)) + 0x20) > (var_b + ret0.length));
        require(!((var_b + ret0.length) < (var_t + ((var_b + (var_s)) + 0x20))) | (var_t > 0x0100000000));
        require(!0 < (var_v));
        require(!bytes1(var_v));
        var_b = 0x20 + (var_t + (0x20 + var_b) - (bytes1(var_t)));
        require(!bytes1(var_b.length));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length, (~((0x0100 ** (0x20 - (bytes1(var_b.length)))) - 0x01)) & (var_ac));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length);
    }
    
    /// @custom:selector    0x36e7081e
    /// @custom:signature   preIssuanceCheck(address arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function preIssuanceCheck(address arg0, uint256 arg1) public payable returns (bytes memory) {
        uint256 var_b = var_b + 0x0100;
        var_c = this.code[16818:17042];
        var_d = 0x02;
        var_d = 0x04;
        var_d = 0x20;
        require(0x02 < var_b.length);
        var_d = 0x0100;
        require(0x03 < var_b.length);
        var_d = 0x40;
        require(0x04 < var_b.length);
        require(0x05 < var_b.length);
        var_d = 0x0800;
        require(0x06 < var_b.length);
        uint256 var_p = (0x20 + (0x20 + (0x20 + (0x04 + var_b)))) - (0x04 + var_b);
        require(!0 < (0x20 * var_b.length));
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_aa108646(var_p); // delegatecall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x40);
        require(!(var_c) > 0x0100000000);
        require(!((var_b + (var_r)) + 0x20) > (var_b + ret0.length));
        require(!((var_b + ret0.length) < (var_s + ((var_b + (var_r)) + 0x20))) | (var_s > 0x0100000000));
        require(!0 < (var_u));
        require(!bytes1(var_u));
        var_b = 0x20 + (var_s + (0x20 + var_b) - (bytes1(var_s)));
        require(!bytes1(var_b.length));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length, (~((0x0100 ** (0x20 - (bytes1(var_b.length)))) - 0x01)) & (var_ab));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length);
    }
    
    /// @custom:selector    0x0e5324be
    /// @custom:signature   getDSService(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getDSService(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        return address(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0x85c022cd
    /// @custom:signature   setTotalInvestorsCount(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setTotalInvestorsCount(uint256 arg0) public payable returns (bool) {
        var_a = 0x0800;
        require(address(msg.sender) == (address(storage_map_c[var_a])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        address var_e = msg.sender;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_d.length) == 0x01, "Not authorized");
        getTotalInvestorsCount = arg0;
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Not authorized");
        getTotalInvestorsCount = arg0;
        return 0x01;
    }
    
    /// @custom:selector    0xf23f8173
    /// @custom:signature   Unresolved_f23f8173(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f23f8173(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(!arg2 > 0x0100000000);
        var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_g = 0x04;
        require((address(msg.sender)) == (address(((storage_map_h[var_g])))), "This function can only called by the registry service");
        var_g = 0x02;
        var_i = (0x20 + (0x04 + var_a)) - (0x04 + var_a);
        require(!bytes1(var_a.length));
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).Unresolved_6f296898(var_i); // staticcall
        require(!ret0.length < 0x20);
        require(var_a.length);
        return 0;
        var_g = 0x0100;
        var_i = (0x20 + (0x04 + var_a)) - (0x04 + var_a);
        require(!bytes1(var_a.length));
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).Unresolved_6a528307(var_i); // staticcall
        require(!ret0.length < 0x20);
        var_g = 0x04;
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_g = 0x04;
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).ACCREDITED(); // staticcall
        require(!ret0.length < 0x20);
        var_i = 0x40;
        require(!bytes1(var_a.length));
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).Unresolved_879c5f17(var_i); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_a.length == (bytes1(var_a.length))), "SafeMath: addition overflow");
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getAccreditedInvestorsCount) < getAccreditedInvestorsCount), "SafeMath: addition overflow");
        getAccreditedInvestorsCount = 0x01 + getAccreditedInvestorsCount;
        if (!var_a.length == 0x01) {
            if (!0x01 > 0x01) {
                require(!var_a.length == 0x01);
                var_a = 0x40 + var_a;
                require(!0x01 > 0x01);
                getUSAccreditedInvestorsCount = getUSAccreditedInvestorsCount - 0x01;
                require(!0x01 > getUSAccreditedInvestorsCount);
                require(!var_a.length == 0x01);
                require(!0x01 > 0x01);
            }
        }
        require(!var_a.length == 0x02);
        var_g = 0x04;
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_g = 0x04;
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).QUALIFIED(); // staticcall
        require(!ret0.length < 0x20);
        var_l = 0x40;
        require(!bytes1(var_a.length));
        require(address(storage_map_h[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_h[var_g]).Unresolved_879c5f17(var_l); // staticcall
        if (!ret0.length < 0x20) {
            if (var_a.length == (var_a.length)) {
                if (!var_a.length == 0x08) {
                    require(!ret0.length < 0x20);
                    require(var_a.length == (bytes1(var_a.length)));
                }
                require(!var_a.length == 0x08);
                require(!0x01 > 0x01);
                require(!0x01 > 0x01);
                require(0x01 == 0);
            }
            require(var_a.length < 0x20);
            require(var_a.length < 0x20);
        }
        require(address(storage_map_h[var_g]).code.length);
        if (!var_a.length == 0x02) {
        }
        require(!var_a.length, "                              ");
        require(!(bytes1(var_a.length)), "                              ");
        require(address(storage_map_h[var_g]).code.length);
        require(address(storage_map_h[var_g]).code.length);
        require(address(storage_map_h[var_g]).code.length);
    }
    
    /// @custom:selector    0xd2bc7a8b
    /// @custom:signature   setAccreditedInvestorsCount(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setAccreditedInvestorsCount(uint256 arg0) public payable returns (bool) {
        var_a = 0x0800;
        require(address(msg.sender) == (address(storage_map_c[var_a])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        address var_e = msg.sender;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_d.length) == 0x01, "Not authorized");
        getAccreditedInvestorsCount = arg0;
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Not authorized");
        getAccreditedInvestorsCount = arg0;
        return 0x01;
    }
    
    /// @custom:selector    0x20d8dad0
    /// @custom:signature   checkWhitelisted(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkWhitelisted(address arg0) public payable returns (bool) {
        var_a = 0x20;
        address var_d = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_d); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).NONE(); // staticcall
        require(!ret0.length < 0x20);
        require(!(bytes1(var_e.length)) == (bytes1(var_e.length)));
        return !(bytes1(var_e.length) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_d); // staticcall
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
        return !(keccak256(var_m) == (keccak256(var_m)));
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
    
    /// @custom:selector    0xc78203ef
    /// @custom:signature   Unresolved_c78203ef(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c78203ef(uint256 arg0) public view returns (uint256) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return storage_map_i[var_h];
        return storage_map_i[var_h];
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
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Insufficient trust level");
        require(bytes1(var_d.length) == 0x01, "Insufficient trust level");
        uint256 var_a = arg0;
        storage_map_c[var_a] = (address(arg1)) | (uint96(storage_map_c[var_a]));
        emit DSServiceSet(arg0, address(arg1));
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Insufficient trust level");
        var_a = arg0;
        storage_map_c[var_a] = (address(arg1)) | (uint96(storage_map_c[var_a]));
        emit DSServiceSet(arg0, address(arg1));
        return 0x01;
    }
    
    /// @custom:selector    0xffb9f0e7
    /// @custom:signature   setJPInvestorsCount(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setJPInvestorsCount(uint256 arg0) public payable returns (bool) {
        var_a = 0x0800;
        require(address(msg.sender) == (address(storage_map_c[var_a])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        address var_e = msg.sender;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_d.length) == 0x01, "Not authorized");
        getJPInvestorsCount = arg0;
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Not authorized");
        getJPInvestorsCount = arg0;
        return 0x01;
    }
    
    /// @custom:selector    0x7f286d21
    /// @custom:signature   setUSAccreditedInvestorsCount(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setUSAccreditedInvestorsCount(uint256 arg0) public payable returns (bool) {
        var_a = 0x0800;
        require(address(msg.sender) == (address(storage_map_c[var_a])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_d.length) == (address(msg.sender)));
        address var_e = msg.sender;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_44276733(var_e); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_d.length) == 0x01, "Not authorized");
        getUSAccreditedInvestorsCount = arg0;
        return 0x01;
        require(address(var_d.length) == (address(msg.sender)), "Not authorized");
        getUSAccreditedInvestorsCount = arg0;
        return 0x01;
    }
    
    /// @custom:selector    0xc6946a12
    /// @custom:signature   validateTransfer(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateTransfer(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_c[var_a])))), "This function can only called by the associated token");
        uint256 var_e = var_e + 0x0100;
        var_h = this.code[16818:17042];
        var_a = 0x02;
        var_a = 0x04;
        var_a = 0x20;
        require(0x02 < var_e.length);
        var_a = 0x0100;
        require(0x03 < var_e.length);
        var_a = 0x40;
        require(0x04 < var_e.length);
        require(0x05 < var_e.length);
        var_a = 0x0800;
        require(0x06 < var_e.length);
        uint256 var_t = (0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_e))))) - (0x04 + var_e);
        require(!0 < (0x20 * var_e.length));
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_a472dc71(var_t); // delegatecall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x40);
        require(!(var_h) > 0x0100000000);
        require(!((var_e + (var_v)) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_w + ((var_e + (var_v)) + 0x20))) | (var_w > 0x0100000000));
        require(!0 < (var_y));
        require(!bytes1(var_y));
        var_e = 0x20 + (var_w + (0x20 + var_e) - (bytes1(var_w)));
        require(!var_e.length);
        var_a = 0x0800;
        var_s = address(storage_map_c[var_a]);
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_66321c9c(var_s); // delegatecall
        require(!ret0.length < 0x20);
        require(var_e.length);
        var_a = 0x0800;
        var_s = address(storage_map_c[var_a]);
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_66321c9c(var_s); // delegatecall
        require(!ret0.length < 0x20);
        require(var_e.length);
        require(!arg2);
        var_a = 0x04;
        var_s = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_s); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ac + ((var_e + var_e.length) + 0x20))) | (var_ac > 0x0100000000));
        require(!0 < (var_ae));
        require(!bytes1(var_ae));
        var_e = 0x20 + (var_ac + (0x20 + var_e) - (bytes1(var_ac)));
        uint256 var_ai = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6f296898(var_ai); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length == arg2);
        var_a = 0x20;
        var_ai = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_ai); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).NONE(); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(bytes1(var_e.length) == (bytes1(var_e.length))), "SafeMath: addition overflow");
        require(!arg2, "SafeMath: addition overflow");
        require(!arg2, "SafeMath: addition overflow");
        return 0x01;
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getTotalInvestorsCount) < getTotalInvestorsCount), "SafeMath: addition overflow");
        getTotalInvestorsCount = 0x01 + getTotalInvestorsCount;
        var_a = 0x04;
        var_ai = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_ai); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ac + ((var_e + var_e.length) + 0x20))) | (var_ac > 0x0100000000));
        require(!0 < (var_ae));
        require(!bytes1(var_ae));
        var_e = 0x20 + (var_ac + (0x20 + var_e) - (bytes1(var_ac)));
        var_a = 0x04;
        uint256 var_ap = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_848924cb(var_ap); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ac + ((var_e + var_e.length) + 0x20))) | (var_ac > 0x0100000000));
        require(!0 < (var_ae));
        require(!bytes1(var_ae));
        var_e = 0x20 + (var_ac + (0x20 + var_e) - (bytes1(var_ac)));
        var_a = 0x0100;
        uint256 var_av = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6a528307(var_av); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).ACCREDITED(); // staticcall
        require(!ret0.length < 0x20);
        var_av = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_av); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_e.length == (bytes1(var_e.length))), "SafeMath: addition overflow");
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getAccreditedInvestorsCount) < getAccreditedInvestorsCount), "SafeMath: addition overflow");
        getAccreditedInvestorsCount = 0x01 + getAccreditedInvestorsCount;
        if (!var_e.length == 0x01) {
            if (!0x01 > 0x01) {
                require(!var_e.length == 0x01);
                var_e = 0x40 + var_e;
                require(!0x01 > 0x01);
                getUSAccreditedInvestorsCount = getUSAccreditedInvestorsCount - 0x01;
                require(!0x01 > getUSAccreditedInvestorsCount);
                require(!var_e.length == 0x01);
                require(!0x01 > 0x01);
            }
        }
        require(!var_e.length == 0x02);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).QUALIFIED(); // staticcall
        require(!ret0.length < 0x20);
        var_ax = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_ax); // staticcall
        if (!ret0.length < 0x20) {
            if (var_e.length == (var_e.length)) {
                if (!var_e.length == 0x08) {
                    require(!ret0.length < 0x20);
                    require(var_e.length == (bytes1(var_e.length)));
                }
                require(!var_e.length == 0x08);
                require(!0x01 > 0x01);
                require(!0x01 > 0x01);
                require(0x01 == 0);
            }
            require(var_e.length < 0x20);
            require(var_e.length < 0x20);
        }
        require(address(storage_map_c[var_a]).code.length);
        if (!var_e.length == 0x02) {
        }
        require(!var_e.length, "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        return 0x01;
        if (!var_e.length) {
        }
    }
    
    /// @custom:selector    0x2043f773
    /// @custom:signature   validateSeize(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateSeize(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_c[var_a])))), "This function can only called by the associated token");
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).ISSUER(); // staticcall
        require(!ret0.length < 0x20);
        var_d = address(arg1);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_d); // staticcall
        require(!(ret0.length < 0x20), "Target wallet type error");
        require(bytes1(var_e.length) == (bytes1(var_e.length)), "Target wallet type error");
        require(!arg2);
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_i + ((var_e + var_e.length) + 0x20))) | (var_i > 0x0100000000));
        require(!0 < (var_k));
        require(!bytes1(var_k));
        var_e = 0x20 + (var_i + (0x20 + var_e) - (bytes1(var_i)));
        uint256 var_o = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6f296898(var_o); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length == arg2);
        var_a = 0x20;
        var_o = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_o); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).NONE(); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(bytes1(var_e.length) == (bytes1(var_e.length))), "SafeMath: addition overflow");
        return 0x01;
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getTotalInvestorsCount) < getTotalInvestorsCount), "SafeMath: addition overflow");
        getTotalInvestorsCount = 0x01 + getTotalInvestorsCount;
        var_a = 0x04;
        var_o = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_o); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_i + ((var_e + var_e.length) + 0x20))) | (var_i > 0x0100000000));
        require(!0 < (var_k));
        require(!bytes1(var_k));
        var_e = 0x20 + (var_i + (0x20 + var_e) - (bytes1(var_i)));
        var_a = 0x04;
        uint256 var_v = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_848924cb(var_v); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_i + ((var_e + var_e.length) + 0x20))) | (var_i > 0x0100000000));
        require(!0 < (var_k));
        require(!bytes1(var_k));
        var_e = 0x20 + (var_i + (0x20 + var_e) - (bytes1(var_i)));
        var_a = 0x0100;
        uint256 var_ab = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6a528307(var_ab); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).ACCREDITED(); // staticcall
        require(!ret0.length < 0x20);
        var_ab = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_ab); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_e.length == (bytes1(var_e.length))), "SafeMath: addition overflow");
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getAccreditedInvestorsCount) < getAccreditedInvestorsCount), "SafeMath: addition overflow");
        getAccreditedInvestorsCount = 0x01 + getAccreditedInvestorsCount;
        if (!var_e.length == 0x01) {
            if (!0x01 > 0x01) {
                require(!var_e.length == 0x01);
                var_e = 0x40 + var_e;
                require(!0x01 > 0x01);
                getUSAccreditedInvestorsCount = getUSAccreditedInvestorsCount - 0x01;
                require(!0x01 > getUSAccreditedInvestorsCount);
                require(!var_e.length == 0x01);
                require(!0x01 > 0x01);
            }
        }
        require(!var_e.length == 0x02);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).QUALIFIED(); // staticcall
        require(!ret0.length < 0x20);
        var_ad = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_ad); // staticcall
        if (!ret0.length < 0x20) {
            if (var_e.length == (var_e.length)) {
                if (!var_e.length == 0x08) {
                    require(!ret0.length < 0x20);
                    require(var_e.length == (bytes1(var_e.length)));
                }
                return 0x01;
                require(!var_e.length == 0x08);
                require(!0x01 > 0x01);
                require(!0x01 > 0x01);
                require(0x01 == 0);
            }
            require(var_e.length < 0x20);
            require(var_e.length < 0x20);
        }
        require(address(storage_map_c[var_a]).code.length);
        if (!var_e.length == 0x02) {
        }
        require(!var_e.length, "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        return 0x01;
        require(address(storage_map_c[var_a]).code.length);
    }
    
    /// @custom:selector    0x2786ff69
    /// @custom:signature   validateIssuance(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function validateIssuance(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_c[var_a])))), "This function can only called by the associated token");
        uint256 var_e = var_e + 0x0100;
        var_h = this.code[16818:17042];
        var_a = 0x02;
        var_a = 0x04;
        var_a = 0x20;
        require(0x02 < var_e.length);
        var_a = 0x0100;
        require(0x03 < var_e.length);
        var_a = 0x40;
        require(0x04 < var_e.length);
        require(0x05 < var_e.length);
        var_a = 0x0800;
        require(0x06 < var_e.length);
        uint256 var_s = (0x20 + (0x20 + (0x20 + (0x04 + var_e)))) - (0x04 + var_e);
        require(!0 < (0x20 * var_e.length));
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_aa108646(var_s); // delegatecall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x40);
        require(!(var_h) > 0x0100000000);
        require(!((var_e + (var_u)) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_v + ((var_e + (var_u)) + 0x20))) | (var_v > 0x0100000000));
        require(!0 < (var_x));
        require(!bytes1(var_x));
        var_e = 0x20 + (var_v + (0x20 + var_e) - (bytes1(var_v)));
        require(!var_e.length);
        require(!arg1);
        var_a = 0x04;
        var_t = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_t); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ab + ((var_e + var_e.length) + 0x20))) | (var_ab > 0x0100000000));
        require(!0 < (var_ad));
        require(!bytes1(var_ad));
        var_e = 0x20 + (var_ab + (0x20 + var_e) - (bytes1(var_ab)));
        uint256 var_ah = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6f296898(var_ah); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length == 0);
        var_a = 0x20;
        var_ah = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_ah); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).NONE(); // staticcall
        require(!ret0.length < 0x20);
        require(!(bytes1(var_e.length)) == (bytes1(var_e.length)));
        var_a = 0x04;
        var_ah = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_ah); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_e.length > 0x0100000000), "SafeMath: addition overflow");
        require(!(((var_e + var_e.length) + 0x20) > (var_e + ret0.length)), "SafeMath: addition overflow");
        require(!((var_e + ret0.length) < (var_ab + ((var_e + var_e.length) + 0x20)) | (var_ab > 0x0100000000)), "SafeMath: addition overflow");
        require(!(0 < (var_ad)), "SafeMath: addition overflow");
        require(!(bytes1(var_ad)), "SafeMath: addition overflow");
        var_e = 0x20 + (var_ab + (0x20 + var_e) - (bytes1(var_ab)));
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_a = storage_map_k[var_at];
        storage_map_c[var_a] = arg1;
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_a = storage_map_k[var_at];
        storage_map_c[var_a] = arg2;
        require(!((0x01 + storage_map_k[var_at]) < storage_map_k[var_at]), "SafeMath: addition overflow");
        var_au = 0x20;
        require(var_e.length < 0x20);
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        storage_map_k[var_at] = 0x01 + storage_map_k[var_at];
        return 0x01;
        storage_map_k[var_at] = 0x01 + storage_map_k[var_at];
        return 0x01;
        require(!0 > 0x01);
        require(0 == 0);
        require(!0x01 > getTotalInvestorsCount);
        getTotalInvestorsCount = getTotalInvestorsCount - 0x01;
        var_a = 0x04;
        var_aj = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).getInvestor(var_aj); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ab + ((var_e + var_e.length) + 0x20))) | (var_ab > 0x0100000000));
        require(!0 < (var_ad));
        require(!bytes1(var_ad));
        var_e = var_au + (var_ab + (0x20 + var_e) - (bytes1(var_ab)));
        var_a = 0x04;
        uint256 var_aw = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_848924cb(var_aw); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_ab + ((var_e + var_e.length) + 0x20))) | (var_ab > 0x0100000000));
        require(!0 < (var_ad));
        require(!bytes1(var_ad));
        var_e = var_au + (var_ab + (0x20 + var_e) - (bytes1(var_ab)));
        var_a = 0x0100;
        uint256 var_bd = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6a528307(var_bd); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).ACCREDITED(); // staticcall
        require(!ret0.length < 0x20);
        var_bd = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_bd); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_e.length == (bytes1(var_e.length))), "SafeMath: addition overflow");
        require(!(0 > 0x01), "SafeMath: addition overflow");
        require(0 == 0, "SafeMath: addition overflow");
        var_e = var_bd + var_e;
        require(!(0x01 > getAccreditedInvestorsCount), "SafeMath: addition overflow");
        getAccreditedInvestorsCount = getAccreditedInvestorsCount - 0x01;
        require(!(var_e.length == 0x01), "SafeMath: addition overflow");
        require(!(0 > 0x01), "SafeMath: addition overflow");
        require(0 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getUSAccreditedInvestorsCount) < getUSAccreditedInvestorsCount), "SafeMath: addition overflow");
        getUSAccreditedInvestorsCount = 0x01 + getUSAccreditedInvestorsCount;
        if (!var_e.length == 0x01) {
            require(!var_e.length == 0x01);
            require(!0 > 0x01);
        }
        require(!var_e.length == 0x02);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).QUALIFIED(); // staticcall
        require(!ret0.length < 0x20);
        var_bf = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_bf); // staticcall
        if (!ret0.length < 0x20) {
            require(!ret0.length < 0x20);
            require(var_e.length == (bytes1(var_e.length)));
            require(!var_e.length == 0x08);
            require(!0 > 0x01);
        }
        var_a = 0x04;
        var_bf = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_bf); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        if (!0 > 0x01) {
            if (0 == 0) {
                require(!0 > 0x01);
                require(0 == 0);
            }
            require(var_e.length < 0x20);
            require(var_e.length < 0x20);
        }
        require(address(storage_map_c[var_a]).code.length);
        if (!var_e.length == 0x02) {
        }
        require(!var_e.length, "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
    }
    
    /// @custom:selector    0x1f227b43
    /// @custom:signature   preTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function preTransferCheck(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        uint256 var_b = var_b + 0x0100;
        var_c = this.code[16818:17042];
        var_d = 0x02;
        var_d = 0x04;
        var_d = 0x20;
        require(0x02 < var_b.length);
        var_d = 0x0100;
        require(0x03 < var_b.length);
        var_d = 0x40;
        require(0x04 < var_b.length);
        require(0x05 < var_b.length);
        var_d = 0x0800;
        require(0x06 < var_b.length);
        uint256 var_q = (0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_b))))) - (0x04 + var_b);
        require(!0 < (0x20 * var_b.length));
        require(address(0xf9267125c9befde549d0f0eb03352d839ff474cb).code.length);
        (bool success, bytes memory ret0) = address(0xf9267125c9befde549d0f0eb03352d839ff474cb).Unresolved_a472dc71(var_q); // delegatecall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x40);
        require(!(var_c) > 0x0100000000);
        require(!((var_b + (var_s)) + 0x20) > (var_b + ret0.length));
        require(!((var_b + ret0.length) < (var_t + ((var_b + (var_s)) + 0x20))) | (var_t > 0x0100000000));
        require(!0 < (var_v));
        require(!bytes1(var_v));
        var_b = 0x20 + (var_t + (0x20 + var_b) - (bytes1(var_t)));
        require(!bytes1(var_b.length));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length, (~((0x0100 ** (0x20 - (bytes1(var_b.length)))) - 0x01)) & (var_ac));
        return abi.encodePacked(var_b.length, (0x20 + (0x20 + var_b)) - var_b, var_b.length);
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
        require(address(store_m), "Contract instance has already been initialized");
        require(!(bytes1(initialized / 0x010000000000000000000000000000000000000000)), "Contract instance has already been initialized");
        require(address(store_m), "Must be initialized from proxy");
        require(address(store_m), "Must be initialized from proxy");
        store_n = store_n + 0x01;
        store_o = 0x05;
        store_n = store_n + 0x01;
        store_o = 0x05;
        isOwner = msg.sender | (uint96(isOwner));
        emit OwnershipTransferred(0, address(msg.sender | (uint96(isOwner))));
        store_n = store_n + 0x01;
        store_o = 0x06;
        store_n = store_n + 0x01;
        store_o = 0x05;
        store_n = 0x01 + store_n;
        store_o = 0x03;
        initialized = 0x010000000000000000000000000000000000000000 | (uint248(initialized));
        store_n = 0x01 + store_n;
        store_o = 0x0a;
        initialized = 0x010000000000000000000000000000000000000000 | (uint248(initialized));
    }
    
    /// @custom:selector    0x65df0d16
    /// @custom:signature   validateBurn(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function validateBurn(address arg0, uint256 arg1) public payable returns (bool) {
        var_a = 0x02;
        require((address(msg.sender)) == (address(((storage_map_c[var_a])))), "This function can only called by the associated token");
        require(!arg1);
        var_a = 0x04;
        var_d = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_h + ((var_e + var_e.length) + 0x20))) | (var_h > 0x0100000000));
        require(!0 < (var_j));
        require(!bytes1(var_j));
        var_e = 0x20 + (var_h + (0x20 + var_e) - (bytes1(var_h)));
        uint256 var_n = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6f296898(var_n); // staticcall
        require(!ret0.length < 0x20);
        require(!var_e.length == arg1);
        var_a = 0x20;
        var_n = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_face1366(var_n); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x20;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).NONE(); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(bytes1(var_e.length) == (bytes1(var_e.length))), "SafeMath: addition overflow");
        return 0x01;
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getTotalInvestorsCount) < getTotalInvestorsCount), "SafeMath: addition overflow");
        getTotalInvestorsCount = 0x01 + getTotalInvestorsCount;
        var_a = 0x04;
        var_n = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_n); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_h + ((var_e + var_e.length) + 0x20))) | (var_h > 0x0100000000));
        require(!0 < (var_j));
        require(!bytes1(var_j));
        var_e = 0x20 + (var_h + (0x20 + var_e) - (bytes1(var_h)));
        var_a = 0x04;
        uint256 var_u = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_848924cb(var_u); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_h + ((var_e + var_e.length) + 0x20))) | (var_h > 0x0100000000));
        require(!0 < (var_j));
        require(!bytes1(var_j));
        var_e = 0x20 + (var_h + (0x20 + var_e) - (bytes1(var_h)));
        var_a = 0x0100;
        uint256 var_aa = (0x20 + (0x04 + var_e)) - (0x04 + var_e);
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_6a528307(var_aa); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).ACCREDITED(); // staticcall
        require(!ret0.length < 0x20);
        var_aa = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_aa); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(!(var_e.length == (bytes1(var_e.length))), "SafeMath: addition overflow");
        require(!(0x01 > 0x01), "SafeMath: addition overflow");
        require(0x01 == 0, "SafeMath: addition overflow");
        require(!((0x01 + getAccreditedInvestorsCount) < getAccreditedInvestorsCount), "SafeMath: addition overflow");
        getAccreditedInvestorsCount = 0x01 + getAccreditedInvestorsCount;
        if (!var_e.length == 0x01) {
            if (!0x01 > 0x01) {
                require(!var_e.length == 0x01);
                var_e = 0x40 + var_e;
                require(!0x01 > 0x01);
                getUSAccreditedInvestorsCount = getUSAccreditedInvestorsCount - 0x01;
                require(!0x01 > getUSAccreditedInvestorsCount);
                require(!var_e.length == 0x01);
                require(!0x01 > 0x01);
            }
        }
        require(!var_e.length == 0x02);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).APPROVED(); // staticcall
        require(!ret0.length < 0x20);
        var_a = 0x04;
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).QUALIFIED(); // staticcall
        require(!ret0.length < 0x20);
        var_ac = 0x40;
        require(!bytes1(var_e.length));
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_879c5f17(var_ac); // staticcall
        if (!ret0.length < 0x20) {
            if (var_e.length == (var_e.length)) {
                if (!var_e.length == 0x08) {
                    require(!ret0.length < 0x20);
                    require(var_e.length == (bytes1(var_e.length)));
                }
                return 0x01;
                require(!var_e.length == 0x08);
                require(!0x01 > 0x01);
                require(!0x01 > 0x01);
                require(0x01 == 0);
            }
            require(var_e.length < 0x20);
            require(var_e.length < 0x20);
        }
        require(address(storage_map_c[var_a]).code.length);
        if (!var_e.length == 0x02) {
        }
        require(!var_e.length, "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        require(address(storage_map_c[var_a]).code.length);
        return 0x01;
        require(address(storage_map_c[var_a]).code.length);
    }
    
    /// @custom:selector    0x0d8e6e2c
    /// @custom:signature   getVersion() public view returns (bytes memory)
    function getVersion() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_n));
        if (!store_n) {
            var_c = 0x02;
            if ((0x20 + var_a) + (0x20 * store_n) > (0x20 + (0x20 + var_a))) {
                if (!0 < (var_a.length * 0x20)) {
                    return abi.encodePacked(0x20, var_a.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x1019c5d4
    /// @custom:signature   Unresolved_1019c5d4(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1019c5d4(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(!arg0 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_e = 0x0800;
        require(address(msg.sender) == (address(storage_map_q[var_e])));
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).contractOwner(); // staticcall
        require(!ret0.length < 0x20);
        require(address(var_a.length) == (address(msg.sender)));
        address var_g = msg.sender;
        require(address(storage_map_q[var_e]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_q[var_e]).Unresolved_44276733(var_g); // staticcall
        require(!(ret0.length < 0x20), "Not authorized");
        require(bytes1(var_a.length) == 0x01, "Not authorized");
        require(var_a.length < 0x20, "Not authorized");
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Not authorized");
        storage_map_r[var_k] = arg1;
        return 0x01;
        storage_map_r[var_k] = arg1;
        return 0x01;
        require(address(var_a.length) == (address(msg.sender)), "Not authorized");
    }
    
    /// @custom:selector    0xfdfc3b92
    /// @custom:signature   Unresolved_fdfc3b92(address arg0, uint64 arg1, uint64 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_fdfc3b92(address arg0, uint64 arg1, uint64 arg2) public payable returns (uint256) {
        require(uint64(arg1));
        var_a = 0x04;
        address var_d = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_8f35a75e(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_e.length > 0x0100000000);
        require(!((var_e + var_e.length) + 0x20) > (var_e + ret0.length));
        require(!((var_e + ret0.length) < (var_f + ((var_e + var_e.length) + 0x20))) | (var_f > 0x0100000000));
        require(!0 < (var_h));
        require(!bytes1(var_h));
        var_e = 0x20 + (var_f + (0x20 + var_e) - (bytes1(var_f)));
        var_a = 0x40;
        address var_l = address(arg0);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).Unresolved_c708789f(var_l); // staticcall
        require(!(ret0.length < 0x20), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(storage_map_s[var_r], "SafeMath: addition overflow");
        require(!(0 < storage_map_s[var_r]), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        require(uint64(arg2) > (uint64(arg1)), "SafeMath: addition overflow");
        require(!(uint64(arg2) > (uint64(arg1))), "SafeMath: addition overflow");
        require(var_e.length < 0x20, "SafeMath: addition overflow");
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "SafeMath: addition overflow");
        var_a = 0;
        require(!((storage_map_c[var_a] + 0) < 0), "SafeMath: addition overflow");
        var_e = 0x40 + var_e;
        require(!(uint64(arg2) > (uint64(arg1))), "                              ");
        require(!var_e.length, "                              ");
        require(!(bytes1(var_e.length)), "                              ");
        return var_e.length;
        var_a = 0x40;
        uint256 var_aa = address(arg0);
        var_l = uint64(arg1);
        require(address(storage_map_c[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_a]).getTransferableTokens(var_aa, var_l); // staticcall
        require(!ret0.length < 0x20);
    }
}
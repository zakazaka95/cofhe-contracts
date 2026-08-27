// SPDX-License-Identifier: MIT

pragma solidity >=0.8.25 <0.9.0;

import {
    FHE,
    eaddress,
    ebool,
    euint8,
    euint16,
    euint32,
    euint64,
    euint128
} from "@fhenixprotocol/cofhe-contracts/FHE.sol";

/// @dev Exposes the internal FHE decrypt-result helpers at an external boundary
/// so their zero-handle behavior can be regression tested.
contract FHEDecryptResultTest {
    function getBool(ebool input) external view returns (bool) {
        return FHE.getDecryptResult(input);
    }

    function getUint8(euint8 input) external view returns (uint8) {
        return FHE.getDecryptResult(input);
    }

    function getUint16(euint16 input) external view returns (uint16) {
        return FHE.getDecryptResult(input);
    }

    function getUint32(euint32 input) external view returns (uint32) {
        return FHE.getDecryptResult(input);
    }

    function getUint64(euint64 input) external view returns (uint64) {
        return FHE.getDecryptResult(input);
    }

    function getUint128(euint128 input) external view returns (uint128) {
        return FHE.getDecryptResult(input);
    }

    function getAddress(eaddress input) external view returns (address) {
        return FHE.getDecryptResult(input);
    }

    function getRaw(bytes32 input) external view returns (uint256) {
        return FHE.getDecryptResult(input);
    }

    function getBoolSafe(ebool input) external view returns (bool, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getUint8Safe(euint8 input) external view returns (uint8, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getUint16Safe(euint16 input) external view returns (uint16, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getUint32Safe(euint32 input) external view returns (uint32, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getUint64Safe(euint64 input) external view returns (uint64, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getUint128Safe(euint128 input) external view returns (uint128, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getAddressSafe(eaddress input) external view returns (address, bool) {
        return FHE.getDecryptResultSafe(input);
    }

    function getRawSafe(bytes32 input) external view returns (uint256, bool) {
        return FHE.getDecryptResultSafe(input);
    }
}

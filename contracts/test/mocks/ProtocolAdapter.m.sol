// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract ProtocolAdapterMock {
    mapping(bytes32 nullifier => bool isContained) internal _nullifierSet;
    mapping(bytes32 root => bool isHistorical) internal _historicalRoots;
    mapping(bytes32 logicRef => mapping(bool consumed => bool isDenied)) internal _deniedLogicRefs;

    function mockAddNullifier(bytes32 nullifier) external {
        _nullifierSet[nullifier] = true;
    }

    function mockAddCommitmentTreeRoot(bytes32 root) external {
        _historicalRoots[root] = true;
    }

    function mockSetLogicRefDenied(bytes32 logicRef, bool consumed, bool isDenied) external {
        _deniedLogicRefs[logicRef][consumed] = isDenied;
    }

    function isNullifierContained(bytes32 nullifier) external view returns (bool isContained) {
        isContained = _nullifierSet[nullifier];
    }

    function isCommitmentTreeRootHistorical(bytes32 root) external view returns (bool isHistorical) {
        isHistorical = _historicalRoots[root];
    }

    function isLogicRefDenied(bytes32 logicRef, bool consumed) external view returns (bool isDenied) {
        isDenied = _deniedLogicRefs[logicRef][consumed];
    }
}

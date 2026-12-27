// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title GmGreeter
/// @notice A tiny Base dApp contract: anyone can say gm and the counter goes up.
contract GmGreeter {
    string public greeting = "gm";
    uint256 public gmCount;

    event Gm(address indexed sender, uint256 count, string message);

    function gm() external {
        gmCount += 1;
        emit Gm(msg.sender, gmCount, greeting);
    }

    function gm(string calldata message) external {
        gmCount += 1;
        emit Gm(msg.sender, gmCount, message);
    }

    function setGreeting(string calldata newGreeting) external {
        greeting = newGreeting;
    }

    function read() external view returns (string memory, uint256) {
        return (greeting, gmCount);
    }
}

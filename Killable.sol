// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Killable {
    address public immutable owner = msg.sender;

    function kill() external {
        require(msg.sender == owner, "Not owner");
        selfdestruct(payable(owner));
    }
}

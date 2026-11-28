// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract VulnVault {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() external {
        uint256 amount = balances[msg.sender];
        require(amount > 0, "rien");
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "echec");
        balances[msg.sender] = 0;
    }
}

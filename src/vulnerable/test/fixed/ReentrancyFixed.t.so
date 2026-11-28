// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../../src/fixed/FixedVault.sol";

contract AttackerFixed {
    FixedVault public vault;

    constructor(FixedVault v) {
        vault = v;
    }

    function attack() external payable {
        vault.deposit{value: msg.value}();
        vault.withdraw();
    }

    receive() external payable {
        if (address(vault).balance >= 1 ether) {
            vault.withdraw();
        }
    }
}

contract ReentrancyFixedTest is Test {
    function test_exploit_fails() public {
        FixedVault vault = new FixedVault();

        vm.deal(address(this), 10 ether);
        vault.deposit{value: 10 ether}();

        AttackerFixed atk = new AttackerFixed(vault);
        vm.deal(address(atk), 1 ether);

        vm.expectRevert();               // l'attaque DOIT échouer
        atk.attack{value: 1 ether}();

        assertEq(address(vault).balance, 10 ether);   // victimes intactes
    }
}

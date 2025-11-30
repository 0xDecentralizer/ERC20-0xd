// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {Decentralizer} from "../src/Decentralizer.sol";
import {DeployDecentralizer} from "../script/DeployDecentralizer.s.sol";

contract TestDecentralizer is Test {
    Decentralizer public decentralizer;
    DeployDecentralizer public deployer;

    function setUp() public {
        deployer = new DeployDecentralizer();
        decentralizer = deployer.run();
    }

    function testInitialSupply() public view {
        uint256 expectedSupply = decentralizer.INITIAL_SUPPLY();

        assertEq(decentralizer.totalSupply(), expectedSupply);
        assertEq(decentralizer.balanceOf(msg.sender), expectedSupply);
    }
}

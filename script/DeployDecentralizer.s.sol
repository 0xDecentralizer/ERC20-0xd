// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {Decentralizer} from "../src/Decentralizer.sol";

contract DeployDecentralizer is Script{

    function run() public returns (Decentralizer){
        vm.startBroadcast();
        Decentralizer d = new Decentralizer();
        vm.stopBroadcast();

        return d;
    }
}

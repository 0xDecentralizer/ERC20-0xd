//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Decentralizer is ERC20{
    uint256 public constant INITIAL_SUPPLY = 1_000_000 * (10 ** 18);
    constructor() ERC20("Decentralizer", "0xD") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}

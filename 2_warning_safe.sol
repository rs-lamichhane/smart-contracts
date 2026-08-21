// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
// SHORT CONTRACT < 700 chars
// Triggers Tier 1 OOD Warning but passes safely
contract ShortSafe {
    uint public x;
    function set(uint _x) external { x = _x; }
}

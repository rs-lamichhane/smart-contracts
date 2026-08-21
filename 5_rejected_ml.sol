// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
// Extremely poor quality code mimicking a honeypot or malicious script
// Expected to be rejected at Tier 1 ML Gate (>0.85 prob)
contract RejectedML {
    address owner;
    function A() payable public { owner = msg.sender; }
    function B() public { selfdestruct(payable(owner)); }
    function C(address t) public { t.delegatecall(bytes("")); }
    function D() public { tx.origin.call(""); }
    function E() public { require(msg.sender == tx.origin); }
    function F() public { block.timestamp; }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
contract VulnerableReentrancy {
    mapping(address => uint256) public balances;
    function deposit() external payable { balances[msg.sender] += msg.value; }
    function withdraw() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "No balance");
        (bool success, ) = msg.sender.call{value: bal}("");
        require(success, "Failed");
        balances[msg.sender] = 0;
    }
    function dummy() public {}
}
/*************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************/
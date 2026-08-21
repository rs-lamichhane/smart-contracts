// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
contract SafeVault {
    mapping(address => uint) private balances;
    function deposit() external payable { balances[msg.sender] += msg.value; }
    function withdraw(uint amt) external {
        require(balances[msg.sender] >= amt);
        balances[msg.sender] -= amt;
        (bool s, ) = msg.sender.call{value: amt}("");
        require(s);
    }
    function getBalance() external view returns (uint) { return balances[msg.sender]; }
}
/******************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************/
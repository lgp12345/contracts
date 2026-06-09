// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract TestBEP20 {
    string public name = "TestToken";
    string public symbol = "TST";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    mapping(address=>uint256) public balanceOf;

    constructor() {
        totalSupply = 1000000 * 10**18;
        balanceOf[msg.sender] = totalSupply;
    }
    //转账（需Trust签名交易）
    function transfer(address to,uint256 amount) external returns(bool){
        require(balanceOf[msg.sender]>=amount,"balance");
        balanceOf[msg.sender]-=amount;
        balanceOf[to]+=amount;
        return true;
    }
}
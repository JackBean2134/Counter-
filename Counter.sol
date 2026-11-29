//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

contract Counter{
    uint public counter;

    constructor(){
        counter = 0;
    }

    /// @notice 计数器 +1
    function count() public{
        counter = counter + 1;
    }

    /// @notice 计数器增加指定数值x
    /// @param x 需要累加的数字
    function add(uint x) public{
        counter = counter + x;
    }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Task{

    function pushNumbers() public pure returns(uint256[10] memory){
        uint256[10] memory numbers;
        uint256 num = 1;

        for (uint i = 0; i < numbers.length;i++) 
        {
            
            numbers[i] = num;
            num++;
        }

        return numbers;
    }

    function callAmountTo(address recipient) public payable {

        (bool success, ) = payable(recipient).call{value:msg.value}("");
        require(success, "Call failed");
    }
}
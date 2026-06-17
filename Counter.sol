// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract Counter {
    uint public counter ; 
    address public  owner;


    modifier onlyOwner () {
        require(msg.sender == owner, "Not owner") ;
        _;
    }

    constructor() {
        owner = msg.sender;
        counter = 0 ;
    }

    function increaseCounter () public  {
        counter += 1 ;
    

    }

    function getCounter() public view returns (uint) {
        return counter ; 

    }

    function resetCounter() public onlyOwner {
        counter = 0 ; 

    }
}
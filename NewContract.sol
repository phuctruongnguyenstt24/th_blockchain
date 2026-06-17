// SPDX-License-Identifier: MIT
pragma solidity >=0.6.12 <0.9.0;

contract NewContract {
    uint number ;
    string name ;
    address user ;
    mapping(address => uint) balances;

    struct Person {
        uint id ; 
        string name;
    }

    function setNumber(uint _number) public {

        number = _number ;
    }

    function getNumber() public view returns(uint){
        return number;
    }


}


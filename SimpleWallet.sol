// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract SimpleWallet {
    address public owner;

    // event Deposited(address indexed from, uint amount);
    // event Withdrawn(address indexed to, uint amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Allow receiving ETH directly
    receive() external payable {
    //     emit Deposited(msg.sender, msg.value);
    }

     function deposit() external payable {
    //     emit Deposited(msg.sender, msg.value);
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    function withdraw(uint amount) public onlyOwner {
        require(address(this).balance >= amount, "Insufficient balance");
        (bool sent, ) = owner.call{value: amount}("");
        require(sent, "Failed to send Ether");
        // emit Withdrawn(owner, amount);
    }
}
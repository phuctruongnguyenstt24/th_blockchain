// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract BankAccount {
    uint private _balance;
 
    function deposit() public payable {

        require(msg.value > 0, "Zero Deposit");
        _balance += msg.value;

    }

    function getBalance() public view returns (uint) {
        return _balance;
    }

    function hasEnoughBalance(uint amount) internal view returns (bool) {
        return _balance >= amount;
    }
}
    contract PremiumBank is BankAccount {
        function checkBalanceForLoan(uint amount) public view returns (bool) {
            return hasEnoughBalance(amount);
        }
    }
    

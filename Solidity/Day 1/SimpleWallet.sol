// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleWallet {
    // State Variables
    address private owner;    // wallet owner
    uint256 private balance;  // internal balance tracker

    //  Events
    event Deposit(address indexed from, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    //  Modifier
    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized: Only owner can call this");
        _;
    }

    //  Constructor
    constructor() {
        owner = msg.sender;   // the deployer becomes the owner
        balance = 0;
    }

    //  Deposit Function
    function deposit() public payable {
        balance += msg.value;             // increase wallet balance
        emit Deposit(msg.sender, msg.value);
    }

    //  Withdraw Function
    function withdraw(uint256 amount) public onlyOwner {
        require(balance >= amount, "Insufficient balance");
        balance -= amount;
        payable(owner).transfer(amount);   // send ETH to owner
        emit Withdrawal(owner, amount);
    }

    //  Get Balance
    function getBalance() public view returns (uint256) {
        return balance;
    }

    //  Get Owner
    function getOwner() public view returns (address) {
        return owner;
    }

    //  Transfer Ownership
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid new owner");
        address oldOwner = owner;
        owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }

    //  Emergency Withdraw
    function emergencyWithdraw() public onlyOwner {
        uint256 oldBalance = balance;
        balance = 0;
        payable(owner).transfer(oldBalance);
        emit Withdrawal(owner, oldBalance);
    }
}

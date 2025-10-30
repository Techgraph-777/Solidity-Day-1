// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Ownable {
    //  State variable to store the owner’s address
    address private owner;

    // Constructor: runs once when the contract is deployed
    constructor() {
        owner = msg.sender; // whoever deploys the contract becomes the owner
    }

    //  Modifier: restrict access to only the owner
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the contract owner");
        _;
    }

    //  Function to transfer ownership to a new address
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid new owner address");
        owner = newOwner;
    }

    // Public view function to get the current owner
    function getOwner() public view returns (address) {
        return owner;
    }
}

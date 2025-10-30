// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    //  State variable to store a number
    uint256 private number;

    //  Function to set the number
    function setNumber(uint256 _number) public {
        number = _number;
    }

    // Function to get (read) the number
    function getNumber() public view returns (uint256) {
        return number;
    }

    //  Function to increment the number by 1
    function increment() public {
        number += 1;
    }

    // Function to decrement the number by 1 (but not below 0)
    function decrement() public {
        if (number > 0) {
            number -= 1;
        }
    }
}

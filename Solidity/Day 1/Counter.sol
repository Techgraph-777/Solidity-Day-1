// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Counter {
    //  State variable to store the count
    uint256 private count;

    //  Event to log whenever count changes
    event CountChanged(uint256 oldCount, uint256 newCount);

    //  Increment function
    function increment() public {
        uint256 oldCount = count;
        count += 1;
        emit CountChanged(oldCount, count);
    }

    //  Decrement function (but not below 0)
    function decrement() public {
        uint256 oldCount = count;
        if (count > 0) {
            count -= 1;
        }
        emit CountChanged(oldCount, count);
    }

    //  Reset function (set count to 0)
    function reset() public {
        uint256 oldCount = count;
        count = 0;
        emit CountChanged(oldCount, count);
    }

    //  View function to get current count
    function getCount() public view returns (uint256) {
        return count;
    }
}

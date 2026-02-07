// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Counter {
    int256 private count;
    address private owner;

    constructor() {
        owner = msg.sender;
    }

    function increment() public {
        count += 1;
    }

    function decrement() public {
        // require - перевірка, якщо умова не виконується, то транзакція відкидається
        require(count > 0, "Count cannot be less than zero!");
        count -= 1;
    }

    function getCount() public view returns (int256) {
        // count -= 1; cannot change state in view function
        return count;
    }

    function reset() public payable {
        // msg.sender - акаунт, який викликав фукнцію
        // msg.value - скільки передано валюти
        require(msg.sender == owner, "You are not the owner!");
        require(msg.value == 2 ether, "Please pay 2 ETH for reset counter!");
        count = 0;
    }
}
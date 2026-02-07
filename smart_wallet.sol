// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Counter {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier OnlyOwner() {
        require(msg.sender == owner, "You are not the owner");
        _;
    }

    receive() external payable {}

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function withdraw(uint256 amount) external OnlyOwner {
        require(amount > 0, "Amount must be > 0");
        require(address(this).balance >= amount, "Not enough balance!");

        (bool success, ) = owner.call{value: amount}("");
        require(success, "Failed to send");
    }

    function withdrawAll() external OnlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "Balance is 0");

        (bool success, ) = owner.call{value: balance}("");
        require(success, "Failed to send");
    }
}
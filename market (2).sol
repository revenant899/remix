// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Market {

    struct Product {
        address seller;
        uint256 price;
        string name;
        bool sold;
    }

    mapping (uint256 => Product) public products;
    uint256 public productCount = 0;

    // parameter types:
    // - memory - тимчасові дані які зникають після завершення функції
    // - calldata - зовнішній параметр, який не змінюється
    function addProduct(string calldata name, uint256 price) external {
        require(bytes(name).length > 0, "Empty name!");
        require(price > 0, "Invalid price!");
        
        products[productCount] = Product({
            seller: msg.sender,
            price: price,
            name: name,
            sold: false
        });

        productCount++;
    }

    // storage data types:
    // - storage - змінює стан контракту (дані зберігаються назавжди)
    // - memory - тимчасові дані які зникають після завершення функції
    function buyProduct(uint256 id) public payable {
        Product storage product = products[id];

        require(!product.sold, "Already sold!");
        require(msg.value == product.price, "Wrong amout of money!");

        (bool success, ) = product.seller.call{value: msg.value}(""); 
        require(success, "Transfer failed."); 

        product.sold = true; 
    }

    function convertEthToUsd(uint256 amount) public pure returns (uint256) {
        // deny: contract state, msg
        return amount * 2029;
    }
}
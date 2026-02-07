// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Booking {

    address owner;

    constructor() {
        owner = msg.sender;
    }


    struct Plane{
        uint id;
        string name;
        address owner;
        bool isActive;
        uint price;
        bool booked;
    }


    mapping (uint256 => Plane) public planes;
    uint256 public planeCount = 0;
    uint256 public totalBookings = 0;

    function addPlane(string calldata name, uint256 price) external {
        require(bytes(name).length > 0, "Empty name!");
        require(price > 0, "Invalid price!");
        
        planes[planeCount] = Plane({
            id: planeCount,
            name: name,
            owner: msg.sender,
            isActive: true,
            price: price,
            booked: false
        });

        planeCount++;
    }

    function bookProduct(uint256 id) public payable {
        Plane storage plane = planes[id];

        require(!plane.booked, "Already booked!");
        require(msg.value == plane.price, "Wrong amout of money!");

        (bool success, ) = plane.owner.call{value: msg.value}(""); 
        require(success, "failed to book."); 

        plane.booked = true; 

        totalBookings++;
    }


    function cancelBook(uint256 id) public {
        Plane storage plane = planes[id];
        require(plane.booked, "Not booked yet!");
        require(msg.sender == plane.owner, "Only owner can cancel book!");

        plane.booked = false;
    }

    function bookingHistory() public view returns (uint256) {
        return totalBookings;
    }

    function totalPlanes() public view returns (uint256) {
        return planeCount;
    }


    // function convertEthToUsd(uint256 amount) public pure returns (uint256) {
    //     return amount * 2029;
    // }
    
    
}

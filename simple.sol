// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract MyContract {
    uint256 myFavoriteNumber;

    struct Person {
        uint256 favoriteNumber;
        string name;
        address wallet;
    }

    Person[] public listOfPeople;
    mapping(string => uint256) public nameToMyFavoriteNumber;
    mapping(address => string) public walletToName;
    mapping(address => uint256) public balances; // Har wallet ka balance

    // Store favorite number
    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;
    }

    // Retrieve favorite number
    function retrieve() public view returns (uint256) {
        return myFavoriteNumber;
    }

    // Add a new person
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name, msg.sender));
        nameToMyFavoriteNumber[_name] = _favoriteNumber;
        walletToName[msg.sender] = _name;
    }

    // Deposit Ether into your balance
    function addBalance() public payable {
        require(msg.value > 0, "You must send some Ether");
        balances[msg.sender] += msg.value;
    }

    // Withdraw your balance
    function withdrawBalance(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        balances[msg.sender] -= _amount;
        payable(msg.sender).transfer(_amount);
    }

    // Check your balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}

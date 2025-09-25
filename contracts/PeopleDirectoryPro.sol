// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PeopleDirectoryPro {
    struct Person {
        string name;
        uint age;
        string email;
        address wallet;
    }

    Person[] public people;
    address public owner;

    event PersonAdded(uint index, string name);
    event PersonUpdated(uint index, string name);

    error NotOwner();
    error InvalidIndex();

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function addPerson(string memory _name, uint _age, string memory _email, address _wallet) public onlyOwner {
        people.push(Person(_name, _age, _email, _wallet));
        emit PersonAdded(people.length - 1, _name);
    }

    function updatePerson(uint _index, string memory _name, uint _age, string memory _email, address _wallet) public onlyOwner {
        if (_index >= people.length) revert InvalidIndex();
        people[_index] = Person(_name, _age, _email, _wallet);
        emit PersonUpdated(_index, _name);
    }

    function getPerson(uint _index) public view returns (Person memory) {
        if (_index >= people.length) revert InvalidIndex();
        return people[_index];
    }

    function totalPeople() public view returns (uint) {
        return people.length;
    }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayStation {
    address public owner;

    event Received(address sender, uint amount);
    event Withdrawn(address to, uint amount);

    constructor() {
        owner = msg.sender;
    }

    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    function withdraw(uint _amount) public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(address(this).balance >= _amount, "Insufficient balance");
        payable(owner).transfer(_amount);
        emit Withdrawn(owner, _amount);
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}

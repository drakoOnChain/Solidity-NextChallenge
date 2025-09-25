// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BadgeNFT is ERC721Enumerable, Ownable {
    uint public maxSupply;
    string public baseTokenURI;
    mapping(address => bool) public minted;

    constructor(
        uint _maxSupply,
        string memory _baseURI
    ) ERC721("BadgeNFT", "BNFT") {
        maxSupply = _maxSupply;
        baseTokenURI = _baseURI;
    }

    function mint() public {
        require(totalSupply() < maxSupply, "Max supply reached");
        require(!minted[msg.sender], "One NFT per wallet allowed");

        uint tokenId = totalSupply();
        _mint(msg.sender, tokenId);
        minted[msg.sender] = true;
    }

    function _baseURI() internal view override returns (string memory) {
        return baseTokenURI;
    }

    function setBaseURI(string memory _newBaseURI) public onlyOwner {
        baseTokenURI = _newBaseURI;
    }
}

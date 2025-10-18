// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract SimpleNFT is ERC721 {
    uint256 public tokenCount;

    constructor() ERC721("SimpleNFT", "SNFT") {}

    function mint() public {
        tokenCount += 1;
        _safeMint(msg.sender, tokenCount);
    }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Simple Airdrop
/// @author Raju
/// @notice One-time ETH claim airdrop
contract SimpleAirdrop {
    address public owner;
    uint256 public claimAmount;

    mapping(address => bool) public hasClaimed;

    event Claimed(address indexed user, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(uint256 _claimAmount) {
        owner = msg.sender;
        claimAmount = _claimAmount;
    }

    function claim() external {
        require(!hasClaimed[msg.sender], "Already claimed");
        require(address(this).balance >= claimAmount, "Insufficient funds");

        hasClaimed[msg.sender] = true;
        payable(msg.sender).transfer(claimAmount);

        emit Claimed(msg.sender, claimAmount);
    }

    function fund() external payable {}

    function withdrawRemaining() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }
}

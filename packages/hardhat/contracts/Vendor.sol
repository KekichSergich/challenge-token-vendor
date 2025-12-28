pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";
import "./YourToken.sol";

contract Vendor is Ownable {
	uint256 public constant tokensPerEth = 100;

event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

	event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);

	YourToken public yourToken;

	constructor(address tokenAddress) Ownable(msg.sender) {
		yourToken = YourToken(tokenAddress);
	}
	
	// ToDo: create a payable buyTokens() function:
	function buyTokens() external payable {
		uint256 tokenAmount = msg.value * tokensPerEth;
		yourToken.transfer(msg.sender, tokenAmount);
		emit BuyTokens(msg.sender, msg.value, tokenAmount);
	}

	// ToDo: create a withdraw() function that lets the owner withdraw ETH
	function withdraw() external onlyOwner {
		payable(msg.sender).transfer(address(this).balance);
	}

	// ToDo: create a sellTokens(uint256 _amount) function:
	function sellTokens(uint256 amount) external {
		yourToken.transferFrom(msg.sender, address(this), amount);
		uint256 ethAmount = amount / tokensPerEth;
		payable(msg.sender).transfer(ethAmount);

        emit SellTokens(msg.sender, amount, ethAmount);
	}
}

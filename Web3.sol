// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract NumberGuessingGame {
    uint256 public secretNumber;
    bool public hasPrizeBeenClaimed;
    uint256 public constant prizeAmount = 10 ether; // This is the prize a winner gets

    constructor() payable {
        // The contract is funded when it's deployed
    }

    // This function can only be called once to set the secret number
    function setSecretNumber(uint256 _number) external {
        require(secretNumber == 0, "Secret number has already been set.");
        secretNumber = _number;
    }

    function guess(uint256 _guess) external payable {
        require(msg.value >= 0.01 ether, "Please send a minimum of 0.01 ether to play.");
        require(!hasPrizeBeenClaimed, "The prize has already been claimed.");

        if (_guess == secretNumber) {
            hasPrizeBeenClaimed = true;
            (bool success, ) = msg.sender.call{value: prizeAmount}("");
            require(success, "Failed to send Ether to the winner.");
        }
    }

    // A function to check if the contract has any balance left
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}

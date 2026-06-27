// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyToken {

    string public name = "CertiK Test Token";
    string public symbol = "CTT";
    uint8 public decimals = 18;
    uint256 public totalSupply = 1000000 * 10**18;

    mapping(address => uint256) public balanceOf;

    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address to, uint256 amount) public returns(bool) {
        require(balanceOf[msg.sender] >= amount);

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        return true;
    }

    // Intentionally insecure function for testing
    function emergencyMint(uint256 amount) public {
        balanceOf[msg.sender] += amount;
        totalSupply += amount;
    }

    // Intentionally insecure function for testing
    function emergencyWithdraw() public {
        payable(msg.sender).transfer(address(this).balance);
    }

    receive() external payable {}
}

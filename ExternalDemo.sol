// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract ExternalDemo {
    string public message;

    function setMessage(string calldata _msg) external {
        message = _msg;
    }
}

contract Caller {
    function callSetMessage(address demoAddr, string memory text) public {
        ExternalDemo(demoAddr).setMessage(text);
    }
}
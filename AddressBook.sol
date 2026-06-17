// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract AddressBook {
    mapping(address => string) private contacts;

    // event ContactAdded(address indexed addr, string name);
    // event ContactUpdated(address indexed addr, string oldName, string newName);
    // event ContactRemoved(address indexed addr, string name);

    function addContact(address _addr, string calldata _name) external {
        require(bytes(contacts[_addr]).length == 0, "Contact already exists");
        contacts[_addr] = _name;
        // emit ContactAdded(_addr, _name);
    }

    function getContact(address _addr) external view returns (string memory) {
        return contacts[_addr];
    }

    function updateContact(address _addr, string calldata _name) external {
        require(bytes(contacts[_addr]).length != 0, "Contact does not exist");
        // string memory old = contacts[_addr];
        contacts[_addr] = _name;
        // emit ContactUpdated(_addr, old, _name);
    }

    function removeContact(address _addr) external {
        require(bytes(contacts[_addr]).length != 0, "Contact does not exist");
        // string memory old = contacts[_addr];
        delete contacts[_addr];
        // emit ContactRemoved(_addr, old);
    }
}
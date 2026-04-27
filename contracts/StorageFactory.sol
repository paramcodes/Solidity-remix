// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import "./SimpleStorage.sol";

// import { SimpleStorage } from "./SimpleStorage.sol"; for importing some selective contracts

contract StorageFactory{

    // SimpleStorage public simpleStorage;
    SimpleStorage[] public listofSimpleStorageContracts;

    function createSimpleStorage()public{
        // simpleStorage = new SimpleStorage();
        // address[] public listofSimpleStorageAddresses;
        SimpleStorage newSimpleStorageContract = new SimpleStorage();
        listofSimpleStorageContracts.push(newSimpleStorageContract);
    }

    function sfStore(uint256 _simpleStorageIndex,uint256 _newSimpleStorageNumber)public{
        SimpleStorage mySimpleStorage = listofSimpleStorageContracts[_simpleStorageIndex];
        mySimpleStorage.store(_newSimpleStorageNumber);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){
        SimpleStorage mySimpleStorage = listofSimpleStorageContracts[_simpleStorageIndex];
        return mySimpleStorage.retrieve(); 
    }
}
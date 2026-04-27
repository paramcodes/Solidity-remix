// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleStorage{
    uint256 public favoriteNumber;

    uint256[] listofFavoriteNumbers;

    struct Person{
        uint256 favoriteNumber;
        string name;
    }

    mapping(string => uint256) public nameToFavoriteNumber;

    Person public myFriend = Person(7,"Santosh");
    Person public myFriend2 = Person({favoriteNumber:8,name:"Raju"});

    Person[] public Friend;
    

    function store(uint256 _favoriteNumber) public virtual {
        favoriteNumber = _favoriteNumber;
        // favoriteNumber++;
    }

    function retrieve() public view returns(uint256){
        return favoriteNumber;
    }

    function addPerson(string memory _name,uint256 _favoriteNumber)public{
        Person memory newPerson = Person({favoriteNumber:_favoriteNumber,name:_name});
        Friend.push(newPerson);
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}
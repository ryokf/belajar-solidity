// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleStorage{
    uint256 public MyFavoriteNumber;

    struct Person{
        string name;
        uint256 favoriteNumber;
    }

    mapping(uint256 => Person) public PeopleList; 

    function store(uint256 number) external {
        MyFavoriteNumber = number;
    }

    function addPeople(uint256 id, string calldata name, uint256 number) public {
        PeopleList[id] = Person(name, number);
    }

    function getPerson(uint256 id) public view returns(Person memory){
        return PeopleList[id];
    }

    //function getAllPeople() public view returns(Person[] memory){
      //  return PeopleList;
    //}
}
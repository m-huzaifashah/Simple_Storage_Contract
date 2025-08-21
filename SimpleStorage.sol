// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

contract SimpleStorage{
    
    uint256 favoriteNum;
    struct Person{
        uint256 num;
        string name;
    }
function retrive() public view returns (uint256){
    return favoriteNum;
}

function store (uint256 _favoriteNum)public virtual {
    favoriteNum=_favoriteNum;
}
mapping (string=>uint256) public nameToNum;
Person[] public listOfpeople;
function add(uint256 _num,string memory _name) public{
    listOfpeople.push(Person(_num,_name));
    nameToNum[_name]=_num;
}
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    event StudentAdded(uint id, string name);
    event StudentUpdated(uint id, string name);

    modifier studentExists(uint _id) {
        require(exists[_id], "Student does not exist");
        _;
    }

    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!exists[_id], "Student already exists");
        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;
        emit StudentAdded(_id, _name);
    }

    function updateStudent(uint _id, string memory _name, uint _age, string memory _department)
        public
        studentExists(_id)
    {
        students[_id] = Student(_id, _name, _age, _department);
        emit StudentUpdated(_id, _name);
    }

    function getStudent(uint _id) public view studentExists(_id) returns (Student memory) {
        return students[_id];
    }
}

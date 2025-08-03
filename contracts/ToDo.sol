// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TodoList {
    uint public taskCount = 0;

    struct Task {
        uint id;
        string content;
        bool completed;
        address owner;
    }

    mapping(uint => Task) private tasks;

    event TaskCreated(uint id, string content, address owner);
    event TaskCompleted(uint id, bool completed);

    // Create a new task with basic validation
    function createTask(string memory _content) public {
        require(bytes(_content).length > 0, "Task content cannot be empty");
        taskCount++;
        tasks[taskCount] = Task(taskCount, _content, false, msg.sender);
        emit TaskCreated(taskCount, _content, msg.sender);
    }

    // Toggle task completion status
    function toggleCompleted(uint _id) public {
        require(_id > 0 && _id <= taskCount, "Invalid task ID");
        Task storage task = tasks[_id];
        require(msg.sender == task.owner, "You are not the owner of this task");
        task.completed = !task.completed;
        emit TaskCompleted(_id, task.completed);
    }

    // Get task details
    function getTask(uint _id) public view returns (string memory content, bool completed, address owner) {
        require(_id > 0 && _id <= taskCount, "Invalid task ID");
        Task memory task = tasks[_id];
        return (task.content, task.completed, task.owner);
    }
}

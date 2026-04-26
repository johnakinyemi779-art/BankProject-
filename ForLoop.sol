pragma solidity ^0.8.18;

contract ForLoop {

    struct Account {
        address user;
        uint256 balance;
    }

    Account[] public accounts;

    function addMultipleAccounts(address[] memory users, uint256[] memory balancesInput) public {
        require(users.length == balancesInput.length, "Input arrays must match");

        for (uint i = 0; i < users.length; i++) {
            accounts.push(Account(users[i], balancesInput[i]));
        }
    }
}

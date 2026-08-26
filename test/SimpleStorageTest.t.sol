//SPDX-License-Identifier: MIT

pragma solidity 0.8.19;

import {SimpleStorage} from "../src/SimpleStorage.sol";
import {Test} from "forge-std/Test.sol";

//We are making a separate test contract that inherits Foundry's Test utilities.
contract SimpleStorageTest is Test {
    SimpleStorage simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    function testStoreAndRetrieve() public {
        simpleStorage.store(7);

        uint256 expectedValue = 7;
        uint256 actualValue = simpleStorage.retrieve();

        assertEq(actualValue, expectedValue);
    }
}

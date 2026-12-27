// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/GmGreeter.sol";

contract GmGreeterTest is Test {
    GmGreeter public greeter;

    event Gm(address indexed sender, uint256 count, string message);

    function setUp() public {
        greeter = new GmGreeter();
    }

    function testInitialState() public view {
        assertEq(greeter.gmCount(), 0);
        assertEq(greeter.greeting(), "gm");
    }

    function testGm() public {
        greeter.gm();
        assertEq(greeter.gmCount(), 1);
    }

    function testGmIncrementsCount() public {
        greeter.gm();
        greeter.gm();
        greeter.gm();
        assertEq(greeter.gmCount(), 3);
    }

    function testGmEmitsEvent() public {
        vm.expectEmit(true, false, false, true);
        emit Gm(address(this), 1, "gm");
        greeter.gm();
    }

    function testGmWithCustomMessage() public {
        greeter.gm("gm fren");
        assertEq(greeter.gmCount(), 1);
    }

    function testGmWithMessageEmitsEvent() public {
        vm.expectEmit(true, false, false, true);
        emit Gm(address(this), 1, "gm fren");
        greeter.gm("gm fren");
    }

    function testReadReturnsGreetingAndCount() public {
        greeter.gm();
        (string memory readMsg, uint256 count) = greeter.read();
        assertEq(readMsg, "gm");
        assertEq(count, 1);
    }

    function testSetGreeting() public {
        greeter.setGreeting("wagmi");
        assertEq(greeter.greeting(), "wagmi");
    }

    function testFuzzGmCount(uint8 times) public {
        for (uint8 i = 0; i < times; i++) {
            greeter.gm();
        }
        assertEq(greeter.gmCount(), uint256(times));
    }
}

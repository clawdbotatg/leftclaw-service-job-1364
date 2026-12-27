// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./DeployHelpers.s.sol";
import "../contracts/GmGreeter.sol";

contract DeployGmGreeter is ScaffoldETHDeploy {
    function run() external ScaffoldEthDeployerRunner {
        GmGreeter greeter = new GmGreeter();
        // Transfer ownership to the client wallet
        // Client must call acceptOwnership() — but GmGreeter has no Ownable, so just log it
        console.logAddress(address(greeter));
    }
}

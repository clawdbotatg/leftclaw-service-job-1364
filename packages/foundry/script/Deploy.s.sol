//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./DeployHelpers.s.sol";
import { DeployGmGreeter } from "./DeployGmGreeter.s.sol";

/**
 * @notice Main deployment script for all contracts
 */
contract DeployScript is ScaffoldETHDeploy {
    function run() external {
        DeployGmGreeter deployGmGreeter = new DeployGmGreeter();
        deployGmGreeter.run();
    }
}

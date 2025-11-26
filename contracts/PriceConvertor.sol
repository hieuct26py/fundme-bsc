// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";


library PriceConvertor {
    function getPrice() internal view returns(uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x2514895c72f50D8bd4B4F9b1110F0D6bD2c97526);
        (, int256 price, , , ) = priceFeed.latestRoundData();
        return uint256(price * 1e10);
    }

    function getConversionRate(uint bnbAmount) internal view returns(uint256) {

        uint256 bnbPrice = getPrice();
        uint256 bnbAmountInUsd = (bnbPrice * bnbAmount) / 1e18;
        return bnbAmountInUsd;

    }

    function getVersion() internal view returns(uint256) {
        return AggregatorV3Interface(0x2514895c72f50D8bd4B4F9b1110F0D6bD2c97526).version();
    }
}
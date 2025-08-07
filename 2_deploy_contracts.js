const EmissionCheck = artifacts.require("EmissionCheck");

module.exports = async function (deployer) {
    // Replace with a valid Ethereum address for the government wallet
    const governmentWallet = "0x1aE0EA34a72D944a8C7603FfB3eC30a6669E454C";
    await deployer.deploy(EmissionCheck, governmentWallet);
};

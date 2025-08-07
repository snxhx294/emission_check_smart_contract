const EmissionCheck = artifacts.require("EmissionCheck");
const { time } = require("@openzeppelin/test-helpers");

contract("EmissionCheck", (accounts) => {
    let contract;
    const [deployer, governmentWallet, owner1, owner2, owner3] = accounts;

    beforeEach(async () => {
        contract = await EmissionCheck.new(governmentWallet, { from: deployer });
    });

    it("should register a vehicle owner", async () => {
        const tx = await contract.registerOwner("Owner1", owner1, { from: owner1 });
        const owner = await contract.vehicleOwners(owner1);

        assert.equal(owner.name, "Owner1", "Owner name was not registered correctly.");
        assert.equal(owner.walletAddress, owner1, "Owner wallet address was not registered correctly.");
    });

    it("should deposit funds", async () => {
        const depositAmount = web3.utils.toWei("1", "ether");
        const tx = await contract.depositFunds({ from: owner1, value: depositAmount });
        const balance = await contract.ownerBalances(owner1);

        assert.equal(balance.toString(), depositAmount, "Funds were not deposited correctly.");
    });

    it("should send reminders and impose fines", async () => {
        // Register the owner
        await contract.registerOwner("Owner2", owner2, { from: owner2 });

        // Deposit sufficient funds
        const depositAmount = web3.utils.toWei("2", "ether");
        await contract.depositFunds({ from: owner2, value: depositAmount });

        // Simulate 365 days passing for initial due date
        await time.increase(365 * 24 * 60 * 60);
        await time.advanceBlock();

        // Send reminders and ignore them
        for (let i = 0; i < 3; i++) {
            await time.increase(7 * 24 * 60 * 60); // 7 days buffer period
            await time.advanceBlock();
            await contract.sendReminder(owner2, { from: deployer });
        }

        // Send the final reminder to impose the fine
        const fineTx = await contract.sendReminder(owner2, { from: deployer });
        assert.equal(fineTx.logs[0].event, "FineImposed", "Fine event was not emitted.");
    });

    it("should measure function latency", async () => {
        // Register the owner
        await contract.registerOwner("Owner3", owner3, { from: owner3 });

        // Simulate 365 days passing
        await time.increase(365 * 24 * 60 * 60);
        await time.advanceBlock();

        // Measure latency
        const start = process.hrtime();
        await contract.sendReminder(owner3, { from: deployer });
        const end = process.hrtime(start);

        console.log(`Function latency: ${end[0]}s ${end[1] / 1e6}ms`);
    });

    it("should measure throughput", async () => {
        // Register the owner
        await contract.registerOwner("Owner3", owner3, { from: owner3 });

        // Simulate 365 days passing
        await time.increase(365 * 24 * 60 * 60);
        await time.advanceBlock();

        // Measure throughput
        const txCount = 150; // Number of transactions to simulate
        const start = process.hrtime();

        for (let i = 0; i < txCount; i++) {
            await contract.sendReminder(owner3, { from: deployer });
        }

        const end = process.hrtime(start);
        const throughput = txCount / (end[0] + end[1] / 1e9);
        console.log(`Throughput: ${throughput} transactions/sec`);
    });
});

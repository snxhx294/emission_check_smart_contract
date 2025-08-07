// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.4.22 <0.9.0;

contract EmissionCheck {
    // Structure to hold vehicle owner details
    struct VehicleOwner {
        string name;
        address walletAddress;
        uint256 lastChecked; // Timestamp of last emissions check
        uint8 ignoredReminders; // Count of ignored reminders
    }

    address public governmentWallet; // Government's wallet for fines
    uint256 public fineAmount = 1000; // Fine amount in wei (1 ether = 10^18 wei)
    uint256 public reminderBuffer = 7 days; // Buffer period for reminders
    mapping(address => VehicleOwner) public vehicleOwners;
    mapping(address => uint256) public ownerBalances; // Tracks funds deposited by owners

    event ReminderSent(address indexed owner, string message);
    event FineImposed(address indexed owner, uint256 fineAmount, string message);
    event FundsDeposited(address indexed owner, uint256 amount, string message);

    // Constructor to set the government's wallet address
    constructor(address _governmentWallet) {
        governmentWallet = _governmentWallet;
    }

    // Register a vehicle owner
    function registerOwner(string memory _name, address _walletAddress) public {
        require(vehicleOwners[_walletAddress].walletAddress == address(0), "Owner already registered.");
        vehicleOwners[_walletAddress] = VehicleOwner({
            name: _name,
            walletAddress: _walletAddress,
            lastChecked: block.timestamp,
            ignoredReminders: 0
        });
    }

    // Allow owners to deposit funds into the contract
    function depositFunds() public payable {
        require(msg.value > 0, "Deposit must be greater than zero.");
        ownerBalances[msg.sender] += msg.value;
        emit FundsDeposited(msg.sender, msg.value, "Funds deposited successfully.");
    }

    // Mechanic sends a reminder to the vehicle owner
    function sendReminder(address _ownerAddress) public {
        VehicleOwner storage owner = vehicleOwners[_ownerAddress];
        require(owner.walletAddress != address(0), "Owner not registered.");
        require(block.timestamp >= owner.lastChecked + 365 days, "Emission check not yet due.");
        require(block.timestamp >= owner.lastChecked + 365 days + owner.ignoredReminders * reminderBuffer, "Buffer period not elapsed.");

        // Send reminder
        emit ReminderSent(_ownerAddress, "Reminder to clean your car filter to reduce emissions.");

        // Increment ignored reminders if the person does not respond within the buffer
        if (block.timestamp >= owner.lastChecked + 365 days + owner.ignoredReminders * reminderBuffer + reminderBuffer) {
            owner.ignoredReminders++;
        }

        // Impose fine if 3 reminders are ignored
        if (owner.ignoredReminders >= 3) {
            imposeFine(_ownerAddress);
            owner.ignoredReminders = 0; // Reset the ignored reminders count
        }
    }

    // Function to reset the emissions check after the car filter is cleaned
    function resetCheck(address _ownerAddress) public {
        VehicleOwner storage owner = vehicleOwners[_ownerAddress];
        require(owner.walletAddress != address(0), "Owner not registered.");
        owner.lastChecked = block.timestamp;
        owner.ignoredReminders = 0;
    }

    // Government imposes a fine on the owner for ignoring reminders
    function imposeFine(address _ownerAddress) private {
        VehicleOwner storage owner = vehicleOwners[_ownerAddress];
        require(owner.walletAddress != address(0), "Owner not registered.");

        // Ensure the owner has sufficient funds deposited
        require(ownerBalances[_ownerAddress] >= fineAmount, "Insufficient funds deposited to pay fine.");

        // Deduct the fine amount from the owner's deposited balance
        ownerBalances[_ownerAddress] -= fineAmount;

        // Transfer the fine amount to the government's wallet
        payable(governmentWallet).transfer(fineAmount);

        // Notify the owner
        emit FineImposed(_ownerAddress, fineAmount, "You have been fined for ignoring emission check reminders.");
    }

    // Allow the contract to receive funds for testing purposes
    receive() external payable {}
}
// Input to the deploy section should be a valid ethereum address
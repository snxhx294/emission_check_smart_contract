# 🚗 Emission Check Smart Contract

A **Solidity-based smart contract** for automating **vehicular emission compliance**, including **owner registration, reminder issuance, fine enforcement, and government fund transfer**.
The system eliminates manual enforcement by using **time-based logic and smart contracts** on Ethereum.

---

## 📌 Project Overview

Vehicle emissions checks are often enforced manually, leading to delays, non-compliance, and lack of transparency.
This project demonstrates how **blockchain smart contracts** can:

* Track emission check deadlines
* Send automated reminders
* Impose fines after repeated non-compliance
* Transfer fines directly to a government wallet
* Ensure transparency and tamper-proof enforcement

---

## 🧩 Smart Contract Features

### 👤 Vehicle Owner Management

* Register vehicle owners with name and wallet address
* Store last emission check timestamp
* Track ignored reminders

### ⏰ Reminder System

* Emission check due every **365 days**
* Reminder buffer of **7 days**
* Automatically escalates ignored reminders

### 💰 Fine Enforcement

* Fine imposed after **3 ignored reminders**
* Fine deducted from owner’s deposited balance
* Funds transferred directly to the government wallet

### 🏦 Fund Handling

* Vehicle owners pre-deposit funds
* Contract ensures sufficient balance before imposing fines

---

## 📂 Repository Structure

```
emission_check_smart_contract/
│
├── contracts/
│   └── EmissionCheck.sol        # Main Solidity smart contract
│
├── migrations/
│   └── 2_deploy_contracts.js    # Deployment script
│
├── test/
│   └── EmissionCheckTest.js     # Unit, performance & latency tests
│
└── README.md
```

---

## ⚙️ Technologies Used

* **Solidity** (Ethereum Smart Contracts)
* **Truffle Framework**
* **JavaScript**
* **Mocha / Chai** (Testing)
* **OpenZeppelin Test Helpers**
* **Ganache** (Local Blockchain)

---

## 🔧 Smart Contract Details

### Key Parameters

* `fineAmount`: 1000 wei
* `reminderBuffer`: 7 days
* `emissionCheckInterval`: 365 days

### Events Emitted

* `ReminderSent`
* `FundsDeposited`
* `FineImposed`

---

## 🚀 Deployment Instructions

### 1️⃣ Install Dependencies

```bash
npm install -g truffle
npm install @openzeppelin/test-helpers
```

### 2️⃣ Start Local Blockchain

```bash
ganache
```

### 3️⃣ Compile Contracts

```bash
truffle compile
```

### 4️⃣ Deploy Contract

```bash
truffle migrate
```

> ⚠️ Make sure to update the government wallet address in:

```js
2_deploy_contracts.js
```

---

## 🧪 Running Tests

```bash
truffle test
```

### Test Coverage Includes:

* Owner registration
* Fund deposits
* Reminder escalation logic
* Fine imposition
* Latency measurement
* Throughput benchmarking

---

## 📈 Performance Evaluation

The test suite also includes:

* **Latency measurement** using `process.hrtime()`
* **Throughput testing** by simulating multiple reminder transactions

These metrics help analyze smart contract scalability in controlled environments.

---

## 🔐 Security Considerations

* Ensures sufficient balance before imposing fines
* Prevents duplicate owner registration
* Uses timestamp-based logic for compliance enforcement

> ⚠️ Note: Role-based access control (e.g., mechanic/government roles) can be enhanced using modifiers in future versions.

---

## 🌱 Future Improvements

* Role-based access control (RBAC)
* Integration with IoT emission sensors
* NFT-based vehicle identity
* Gas optimization
* On-chain analytics dashboard

---

## 📜 License

This project is licensed under the **GNU GPL v3.0** License.

---

## 🙌 Author

**Sneha Mazumder**
Final Year CS Student | Blockchain & Systems Research
📌 Academic / Research Demonstration Project

* Write a **report version** for college submission

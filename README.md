# PredictaSTX

## 🎯 Advanced Prediction Market Platform

PredictaSTX is a sophisticated decentralized prediction market protocol built on the Stacks blockchain, enabling users to speculate on Bitcoin price movements with automated settlement and transparent reward distribution.

### 🌟 Overview

PredictaSTX revolutionizes price prediction markets by creating a trustless environment where participants can stake STX tokens on Bitcoin price direction. The platform features dynamic market creation, oracle-based resolution, proportional reward distribution, and built-in fee mechanisms. Smart contract automation ensures fair payouts while maintaining complete transparency in market operations and user participation.

## 🚀 Features

- **🏪 Dynamic Market Creation**: Contract owners can create prediction markets with customizable parameters
- **📈 Binary Price Predictions**: Users can bet on Bitcoin price going "up" or "down"
- **💰 STX Token Staking**: Participants stake STX tokens to enter predictions
- **🤖 Oracle-Based Resolution**: Automated market resolution using trusted oracle feeds
- **💸 Proportional Rewards**: Fair distribution of winnings based on stake proportions
- **🔧 Administrative Controls**: Configurable parameters for fees, minimum stakes, and oracle management
- **🛡️ Security First**: Built-in safety checks and error handling
- **📊 Transparent Operations**: All market data and user interactions are publicly verifiable

## 📋 Smart Contract Specifications

### Core Functions

#### Market Management

- `create-market`: Create new prediction markets with start/end blocks and initial price
- `resolve-market`: Oracle function to settle markets with final Bitcoin price
- `get-market`: Retrieve market information and statistics

#### User Interactions

- `make-prediction`: Submit price predictions with STX stakes
- `claim-winnings`: Claim proportional rewards after market resolution
- `get-user-prediction`: View user's prediction details for specific markets

#### Administrative Functions

- `set-oracle-address`: Update authorized oracle address
- `set-minimum-stake`: Adjust minimum STX staking requirement
- `set-fee-percentage`: Configure platform fee structure (max 100%)
- `withdraw-fees`: Allow contract owner to withdraw accumulated fees

### Data Structures

#### Markets Map

```clarity
{
  start-price: uint,      ;; Initial Bitcoin price
  end-price: uint,        ;; Final Bitcoin price (set by oracle)
  total-up-stake: uint,   ;; Total STX staked on "up" predictions
  total-down-stake: uint, ;; Total STX staked on "down" predictions
  start-block: uint,      ;; Market opening block
  end-block: uint,        ;; Market closing block
  resolved: bool          ;; Market resolution status
}
```

#### User Predictions Map

```clarity
{
  prediction: string-ascii 4, ;; "up" or "down"
  stake: uint,                 ;; STX amount staked
  claimed: bool                ;; Reward claim status
}
```

### Constants & Configuration

- **Minimum Stake**: 1 STX (1,000,000 microSTX)
- **Platform Fee**: 2% of winnings
- **Prediction Options**: "up" or "down"
- **Access Control**: Contract owner and oracle-based permissions

## 🛠️ Development Setup

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks smart contract development toolkit
- [Node.js](https://nodejs.org/) (v16 or higher)
- [Git](https://git-scm.com/)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/david-u128/predicta-stx.git
   cd predicta-stx
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Initialize Clarinet project**

   ```bash
   clarinet check
   ```

### Project Structure

```
predicta-stx/
├── contracts/
│   └── predicta-stx.clar      # Main smart contract
├── tests/
│   └── predicta-stx.test.ts   # Test suites
├── settings/
│   ├── Devnet.toml           # Development network config
│   ├── Testnet.toml          # Testnet configuration
│   └── Mainnet.toml          # Mainnet configuration
├── Clarinet.toml             # Project configuration
├── package.json              # Node.js dependencies
├── tsconfig.json             # TypeScript configuration
├── vitest.config.js          # Test configuration
└── README.md                 # Project documentation
```

## 🧪 Testing

### Run Test Suite

```bash
# Run all tests
npm test

# Run tests with coverage and cost analysis
npm run test:report

# Watch mode for continuous testing
npm run test:watch

# Check contracts for syntax and type errors
clarinet check
```

### Test Coverage

The test suite covers:

- Market creation and validation
- User prediction submissions
- Oracle-based market resolution
- Reward calculation and distribution
- Administrative function access control
- Error handling and edge cases

## 🚀 Deployment

### Local Development

1. **Start Clarinet console**

   ```bash
   clarinet console
   ```

2. **Deploy contract locally**

   ```clarity
   ::deploy_contract predicta-stx
   ```

### Testnet Deployment

1. **Configure testnet settings**

   ```bash
   # Edit settings/Testnet.toml with your configuration
   ```

2. **Deploy to testnet**

   ```bash
   clarinet deploy --testnet
   ```

### Mainnet Deployment

1. **Configure mainnet settings**

   ```bash
   # Edit settings/Mainnet.toml with production configuration
   ```

2. **Deploy to mainnet**

   ```bash
   clarinet deploy --mainnet
   ```

## 📊 Usage Examples

### Creating a Market

```clarity
;; Create a new prediction market
(contract-call? .predicta-stx create-market 
  u50000    ;; Start price: $50,000
  u1000     ;; Start block
  u1100)    ;; End block (100 blocks duration)
```

### Making a Prediction

```clarity
;; Predict Bitcoin price will go up, stake 5 STX
(contract-call? .predicta-stx make-prediction 
  u0        ;; Market ID
  "up"      ;; Prediction direction
  u5000000) ;; Stake: 5 STX
```

### Resolving a Market

```clarity
;; Oracle resolves market with final price
(contract-call? .predicta-stx resolve-market 
  u0        ;; Market ID
  u52000)   ;; End price: $52,000
```

### Claiming Winnings

```clarity
;; Claim proportional rewards
(contract-call? .predicta-stx claim-winnings u0)
```

## 🔒 Security Considerations

### Access Control

- **Contract Owner**: Can create markets, adjust parameters, and withdraw fees
- **Oracle**: Authorized to resolve markets with final prices
- **Users**: Can make predictions and claim winnings

### Safety Mechanisms

- Minimum stake requirements prevent spam
- Market timing validation ensures fair participation
- Balance checks prevent insufficient fund transactions
- Claim protection prevents double-spending rewards

### Error Handling

- Comprehensive error codes for all failure scenarios
- Input validation for all parameters
- State verification before critical operations

## 🤝 Contributing

We welcome contributions to PredictaSTX! Please follow these guidelines:

1. **Fork the repository**
2. **Create a feature branch**

   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Write tests** for new functionality
4. **Ensure all tests pass**

   ```bash
   npm test
   ```

5. **Submit a pull request**

### Development Guidelines

- Follow Clarity best practices
- Write comprehensive test coverage
- Document all public functions
- Use descriptive variable names
- Include error handling for edge cases

## 📄 License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.

## 🔗 Links

- **Stacks Documentation**: [docs.stacks.co](https://docs.stacks.co)
- **Clarinet Documentation**: [docs.hiro.so/clarinet](https://docs.hiro.so/clarinet)
- **Clarity Language Reference**: [docs.stacks.co/clarity](https://docs.stacks.co/clarity)

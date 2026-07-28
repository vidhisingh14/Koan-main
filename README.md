# 🚀 Koan - No-Code DeFi Platform

**Koan** is a powerful no-code platform that enables users to design complex DeFi workflows and deploy decentralized applications through an intuitive node-based visual interface. With built-in AI agents and comprehensive DeFi protocol integrations, Koan makes blockchain development accessible to everyone.

## 🎯 Our Mission

**Koan is designed to be inclusive, not exclusive.** Our aim is to enable anyone to build and code their ideas, regardless of their technical background or blockchain experience. We believe that the advantages of web3 technology should be accessible to everyone: from complete beginners to seasoned developers. By providing intuitive visual tools and AI-powered assistance, we're democratizing access to decentralized finance and empowering creators from all walks of life to participate in the web3 revolution.

## 🌟 Key Features

- **🎨 Visual Workflow Builder**: Drag-and-drop node-based interface powered by React Flow
- **🤖 AI-Powered Generation**: Natural language input to automatically generate DeFi workflows
- **🔗 Multi-Protocol Integration**: Native support for 1inch, Uniswap, Aave, Chainlink, and more
- **⚡ Real-time Execution**: Live monitoring and execution of blockchain workflows
- **🌐 Cross-chain Support**: Bridge assets and execute operations across multiple networks
- **📱 Modern UI/UX**: Beautiful, responsive interface built with Next.js and Tailwind CSS

## 🏗️ Architecture

Koan consists of three main components working together to provide a seamless no-code DeFi experience:

![Koan Architecture](Architecture.png)

### 🎯 Component Overview

#### **Frontend** (`/frontend`)
- **Technology**: Next.js 14 with React 18, TypeScript, Tailwind CSS
- **Purpose**: Interactive visual workflow designer and user interface
- **Key Features**:
  - React Flow-based node editor for visual workflow design
  - Real-time preview and testing capabilities
  - Responsive modern UI with dark/light themes
  - Component library with 80+ custom components

#### **Backend** (`/backend`) 
- **Technology**: TypeScript, Express.js, Socket.io
- **Purpose**: DeFi workflow execution engine and API services
- **Key Features**:
  - Generic execution engine supporting custom node types
  - Real-time workflow execution with progress monitoring
  - Native integrations with major DeFi protocols
  - WebSocket support for live updates

#### **AI Agents** (`/agents`)
- **Technology**: Python, FastAPI, OpenAI/Anthropic APIs
- **Purpose**: Natural language processing and intelligent workflow generation
- **Key Features**:
  - Multi-agent orchestration with agno-agi framework
  - Natural language to workflow conversion
  - Smart contract analysis and optimization
  - Automated DeFi strategy generation

## 🚀 Quick Start

### Prerequisites

- **Node.js** 18+ and npm/pnpm
- **Python** 3.12+ 
- **Git**

### 1. Clone Repository

```bash
git clone <repository-url>
cd Lowcode_defi
```

### 2. Setup Frontend

```bash
cd frontend
npm install
# Create .env.local — see "Environment Variables" below
npm run dev
```

The frontend will be available at `http://localhost:3000`

### 3. Setup Backend

```bash
cd backend
npm install
# Create .env — see "Environment Variables" below
npm run dev
```

The backend API will be available at `http://localhost:3001`

### 4. Setup AI Agents

```bash
cd agents
# Using UV (recommended)
uv venv && source .venv/bin/activate && uv sync

# Or using pip
python -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt

# Add API keys to .env file
cd src && python main.py
```

The AI agents API will be available at `http://localhost:8000`

## 🔐 Environment Variables

No environment file is committed to this repository — not even a `.example`
template. Create the files below by hand and keep them out of version control
(`.gitignore` already covers every `.env` pattern).

**`frontend/.env.local`**

| Variable | Required | Notes |
|---|---|---|
| `NEXT_PUBLIC_BACKEND_URL` | yes | `http://localhost:3001` in development |
| `NEXT_PUBLIC_AGENT_URL` | yes | `http://localhost:8000` in development |
| `NEXT_PUBLIC_GITHUB_CLIENT_ID` | for publishing | OAuth app client ID — public by design |
| `GITHUB_CLIENT_SECRET` | for publishing | **Secret.** Server-side only; never prefix with `NEXT_PUBLIC_` |
| `NEXT_PUBLIC_ONEINCH_API_KEY` | for live swaps | From https://portal.1inch.dev/ |
| `NEXT_PUBLIC_SUPABASE_URL` | optional | Project persistence |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | optional | Project persistence |
| `NEXT_PUBLIC_WALLETCONNECT_PROJECT_ID` | optional | From https://cloud.walletconnect.com/ |

**`backend/.env`**

| Variable | Required | Notes |
|---|---|---|
| `ONEINCH_API_KEY` | for live swaps | Template mode works without it |
| `PORT` | no | Defaults to `3001` |
| `NODE_ENV` | no | `development` / `production` |
| `FRONTEND_URL` | yes | CORS origin, e.g. `http://localhost:3000` |
| `ETHEREUM_RPC_URL` | per chain | Also `POLYGON_`, `ARBITRUM_`, `OPTIMISM_`, `BASE_`, `AVALANCHE_`, `BSC_` |
| `AVALANCHE_FUJI_RPC_URL` | for ICM nodes | Testnet endpoint |

**`agents/.env`**

| Variable | Required | Notes |
|---|---|---|
| `ANTHROPIC_API_KEY` | yes | Workflow generation |
| `ETH_RPC_URL` | yes | Also used by the benchmark's mainnet fidelity check |
| `POLYGON_RPC_URL` | optional | |

> Anything marked **Secret** must never be committed or exposed to the browser.
> A `NEXT_PUBLIC_` prefix ships the value to the client.

## 🔧 Project Structure

```
Koan/
├── frontend/              # Next.js React application
│   ├── app/              # App router pages and API routes
│   ├── components/       # 80+ reusable UI components
│   ├── lib/              # Utilities, clients, and integrations
│   └── public/           # Static assets
├── backend/              # TypeScript execution engine
│   ├── src/
│   │   ├── engine/       # Generic workflow execution engine
│   │   ├── nodes/        # DeFi protocol node implementations
│   │   ├── routes/       # Express.js API endpoints
│   │   └── services/     # Core business logic services
│   └── dist/             # Compiled JavaScript output
├── agents/               # Python AI agent system
│   ├── src/
│   │   ├── agents/       # AI agent implementations
│   │   ├── api/          # Backend integration client
│   │   └── workflow/     # Workflow generation logic
│   └── requirements.txt  # Python dependencies
├── contracts/            # Smart contract examples and templates
├── scripts/              # Development and testing scripts
└── README.md            # This file
```

## 🔌 Supported DeFi Protocols

- **1inch**: DEX aggregation and optimal swap routing
- **Uniswap V3**: Concentrated liquidity and swaps
- **Aave**: Lending and borrowing protocols
- **Chainlink**: Decentralized price oracles
- **Fusion+**: Cross-chain bridge and asset transfers
- **Gnosis Safe**: Multi-signature wallet operations
- **Maker**: CDP creation and DAI generation

## 🎯 Use Cases

### DeFi Applications
- **DEX Aggregators**: Multi-protocol swap routing
- **Yield Farming**: Automated liquidity provision strategies
- **Portfolio Management**: Multi-asset rebalancing and monitoring
- **Arbitrage Bots**: Cross-exchange profit opportunities

### DAO Tools
- **Governance Platforms**: Proposal creation and voting systems
- **Treasury Management**: Multi-sig operations and fund allocation
- **Community Tools**: Token distribution and reward systems

### Cross-chain Operations
- **Bridge Applications**: Asset transfers between networks
- **Multi-chain Strategies**: Coordinated operations across blockchains
- **Liquidity Optimization**: Capital efficiency across protocols

## 🧠 AI-Powered Workflow Generation

Koan's AI agents can understand natural language requests and automatically generate complete DeFi workflows:

**Example Inputs:**
- *"Create a swap application for ETH, USDC, and WBTC with slippage protection"*
- *"Build a yield farming strategy for Uniswap V3 with automated rebalancing"*
- *"Set up a cross-chain bridge for moving assets between Ethereum and Polygon"*

The AI system analyzes these requests and produces executable workflows with:
- Appropriate node selections and configurations
- Proper error handling and validation
- Optimized execution paths
- Security best practices

## 📊 Monitoring & Analytics

- **Real-time Execution**: Live progress tracking for all workflow steps
- **Performance Metrics**: Gas usage, execution time, and success rates
- **Error Handling**: Comprehensive logging and debugging information
- **Historical Data**: Execution history and analytics dashboard

## 🛡️ Security Features

- **Input Validation**: Comprehensive parameter checking and sanitization
- **Access Controls**: Role-based permissions and authentication
- **Audit Logging**: Complete execution history and audit trails
- **Safe Execution**: Sandboxed environment for workflow testing

## 📄 License

This project is proprietary and All Rights Reserved - see the [LICENSE](LICENSE) file for details.

## 🆘 Support (Coming soon)
- **Documentation**: [Full documentation](docs/)
- **Issues**: [GitHub Issues](issues/)
- **Discussions**: [GitHub Discussions](discussions/)

---

**Built with ❤️ for the DeFi community**

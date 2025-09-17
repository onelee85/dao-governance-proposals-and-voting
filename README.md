# DAO 治理提案与投票系统

## 项目概述

在一个人人被大型企业控制的反乌托邦未来，一群勇敢的技术人员和活动家组成了一个名为**去中心化抵抗组织**（The Decentralized Resistance）的地下运动。他们的使命是创建一个由人民治理的新社会，摆脱企业霸主的暴政。他们相信区块链技术是建立公平透明治理系统的关键。

作为**去中心化抵抗组织**的核心开发者，你的任务是创建能够使这个新社会蓬勃发展的智能合约。

## 技术栈

本项目基于 Scaffold-ETH 2 构建，使用以下技术：

- [NextJS](https://nextjs.org/)
- [RainbowKit](https://www.rainbowkit.com/)
- [Foundry](https://book.getfoundry.sh/)
- [Wagmi](https://wagmi.sh/)
- [Viem](https://viem.sh/)
- [Solidity](https://docs.soliditylang.org/)

## 项目结构

```
packages/
├── foundry/          # 智能合约部分
│   ├── contracts/    # Solidity智能合约
│   ├── scripts/      # 部署脚本
│   └── test/         # 合约测试
└── nextjs/           # 前端应用
    ├── app/          # Next.js应用路由
    ├── components/   # React组件
    └── hooks/        # 自定义React hooks
```

## 挑战描述

**去中心化抵抗组织**持续发展壮大，希望建立一个系统，让任何成员（代币持有者）都能提出新想法，社区可以对这些想法进行投票。

你将从 `packages/foundry/contracts/Governance.sol` 开始任务，运用你的 Solidity 技能帮助**去中心化抵抗组织**有效治理自身。

## 功能要求

你需要实现以下治理功能：

1. 提案创建
2. 社区投票
3. 提案执行
4. 代币加权投票机制

## 快速开始

### 环境要求

在开始之前，需要安装以下工具：

- [Node (>= v20.18.3)](https://nodejs.org/en/download/)
- Yarn ([v1](https://classic.yarnpkg.com/en/docs/install/) 或 [v2+](https://yarnpkg.com/getting-started/install))
- [Git](https://git-scm.com/downloads)
- [Foundry](https://book.getfoundry.sh/getting-started/installation)

### 安装步骤

```bash
# 克隆项目
git clone <repository-url>

# 安装依赖
yarn install

# 启动本地网络
yarn chain

# 部署合约（在新终端）
yarn deploy

# 启动前端应用（在新终端）
yarn start
```

## 智能合约说明

### 核心合约

1. `DecentralizedResistanceToken.sol` - 治理代币合约
2. `Governance.sol` - 核心治理合约（需要你完成）

### 主要功能

- **代币分发** - 为抵抗组织成员提供治理代币
- **提案系统** - 允许代币持有者创建和提交提案
- **投票机制** - 基于代币持有量的加权投票
- **提案执行** - 通过的提案可以被执行

## 开发指南

### 合约开发

1. 在 `packages/foundry/contracts/Governance.sol` 中实现治理逻辑
2. 使用 `forge test` 运行测试
3. 使用 `forge script` 部署合约

### 前端开发

1. 前端应用会自动适应智能合约的更改
2. 使用自定义 hooks 与合约交互
3. 利用预构建的 web3 组件快速开发

## 贡献指南

我们欢迎任何形式的贡献！请参考 [CONTRIBUTING.md](CONTRIBUTING.md) 了解详细信息。

## 许可证

本项目基于 MIT 许可证开源。

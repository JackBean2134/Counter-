## 📖项目介绍

本项目实现一个简单计数器智能合约，部署在以太坊 Sepolia 测试网。
功能：

1. 合约部署时计数器初始化为 0
2. `count()`：计数器自增 +1
3. `add(uint x)`：计数器增加传入的数值 x
4. `counter` 公开状态变量，可以读取当前计数器数值

> 
> 知识点复习：

- 读取`counter`为只读查询，**不消耗 Gas，不需要发送交易**
- `count()`、`add(uint x)` 修改链上存储状态，需要发起交易，消耗 Gas

## 🛠️技术栈

- 合约语言：Solidity `^0.8.0`
- IDE：Remix IDE
- 部署网络：Ethereum Sepolia 测试网
- 钱包：MetaMask

## 📄合约源码 Counter.sol
```
//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

contract Counter{
    uint public counter;

    constructor(){
        counter = 0;
    }

    /// @notice 计数器 +1
    function count() public{
        counter = counter + 1;
    }

    /// @notice 计数器增加指定数值x
    /// @param x 需要累加的数字
    function add(uint x) public{
        counter = counter + x;
    }
}
```

## 🚀部署 & 操作步骤

1. 打开 [Remix IDE](https://remix.ethereum.org/)，新建 `Counter.sol`，粘贴合约代码
2. 编译器选择 `0.8.x` 版本，编译合约，产出**字节码**、**ABI**
3. Remix 环境切换为 `Injected Provider - MetaMask`，MetaMask 切换至 Sepolia 测试网，账户拥有测试 ETH
4. 点击 `Deploy` 部署合约，MetaMask 确认交易，获得合约地址
5. 交互合约：
   - 调用 `count()`：计数器 + 1（发起链上交易）
   - 调用 `add(5)`：计数器加 5（发起链上交易）
   - 点击 `counter` 读取当前计数值（只读，无交易）

## 🔗链上信息（真实数据）
- 部署网络：Sepolia Testnet
- 合约地址：`0x93f43b3D5303d792B347308B334F57bd45a5E53C`
- 合约部署交易Hash：`0xb160c5b1bd90db86943a8553f10db23f7361432a053cb39e81e360a24b184bdf`
- count()第1次调用交易Hash：`0x5179e6b81a2aea516b414e4a063abdfaefdd4d61e1345537add5dbb993d2ca88`
- count()第2次调用交易Hash：`0x32b5d5dd84d475451bf6e3ee393ab102218aa8d52c3447d1cb1e52b0ed4c61a4`
- add()调用交易Hash：`0x860ea73ce92d43e4eaa8ba10f26b15efcdabc21b209ff75e604aace51c304b3a`
- Sepolia区块链浏览器：https://sepolia.etherscan.io/


> 
> 观察链上交易字段：
> 
> 
> 1. 部署合约交易：`to`字段为空，`data`为合约字节码
> 2. 调用合约函数交易：`to`为合约地址，`data`是函数选择器 + 参数编码
> 3. 链上仅存储字节码，**ABI 不会上链**

## 📚本课核心知识点笔记

1. EVM 是图灵完备虚拟机，依靠**Gas 机制解决停机问题**；Out‑of‑Gas 会全部回滚状态，已消耗 Gas 不予退还。
2. 账户模型
   - EOA 外部账户（私钥控制）：唯一可以发起链上新交易；
   - 合约账户（代码控制）：不能发起新交易，仅可以在现有交易内部消息调用其他合约；Gas 全部由 EOA 支付。
3. Solidity 编译产物
   - 字节码：部署上链，EVM 执行机器码；
   - ABI：链下 JSON 接口文档，用于钱包、前端编码调用参数，不上链。
4. EIP‑1559 手续费：`baseFee`（销毁） + `tip小费`（给到验证者）。
5. 函数区分：修改 storage 存储需要发送交易消耗 Gas；只读 view 查询不需要交易，免费。

## ✨作业说明

本仓库为课程练习作业，用于熟悉 Solidity 合约：编写 → 编译 → 部署 → 合约调用完整流程。

---

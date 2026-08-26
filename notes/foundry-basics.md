# Foundry Basics

## What is Foundry?

**Foundry** is a Solidity development toolkit used to build, test, deploy and interact with Ethereum smart contracts.

The main tools are:

* **Forge** → build, test and run Solidity scripts.
* **Anvil** → local Ethereum blockchain/node for development.
* **Cast** → command-line tool for interacting with contracts and chains.
* **Chisel** → interactive Solidity REPL/scratchpad.

---

## Forge

Forge is the main development tool inside Foundry.

### `forge build`

Compiles the Solidity project.

It reads the contracts and generates compiled artifacts such as the ABI and bytecode.

```bash
forge build
```

### `forge test`

Runs Solidity tests.

Forge:

1. Compiles the contracts if necessary.
2. Finds test contracts.
3. Runs `setUp()`.
4. Finds functions beginning with `test`.
5. Executes them.
6. Reports PASS or FAIL.

Example:

```bash
forge test
```

Our test output:

```text
[PASS] testStoreAndRetrieve()
```

### `forge fmt`

Automatically formats Solidity files.

```bash
forge fmt
```

### `forge script`

Runs Solidity scripts, such as deployment scripts.

Example:

```solidity
contract DeploySimpleStorage is Script {
    function run() external returns (SimpleStorage) {
        vm.startBroadcast();

        SimpleStorage simpleStorage = new SimpleStorage();

        vm.stopBroadcast();

        return simpleStorage;
    }
}
```

`vm.startBroadcast()` tells Foundry that subsequent transactions should be broadcast using the configured account.

`new SimpleStorage()` deploys a new instance of the `SimpleStorage` contract.

`vm.stopBroadcast()` stops recording/broadcasting transactions.

---

## Anvil

**Anvil is Foundry's local Ethereum blockchain/node.**

Instead of deploying to Sepolia or Ethereum while developing, we can run our own blockchain locally.

Anvil provides:

* Local funded development accounts.
* Private keys for testing only.
* A local RPC endpoint.
* Fast transactions.
* No real ETH required.

Typical flow:

```text
Start Anvil
    ↓
Deploy contract locally
    ↓
Interact with contract
    ↓
Run tests/debug
```

Anvil is useful because development is fast, free and isolated from real networks.

---

## Cast

**Cast is Foundry's command-line tool for interacting with Ethereum.**

### `cast send`

Sends a transaction that changes blockchain state.

For example:

```text
store(7)
```

would require a transaction because it changes a state variable.

### `cast call`

Reads data from a contract without changing state.

For example:

```text
retrieve()
```

can be read using a call because it is a `view` function.

Mental model:

```text
cast send = WRITE → transaction → changes state

cast call = READ → no state change
```

---

## Foundry Project Structure

```text
src/
```

Contains the actual Solidity contracts.

Example:

```text
src/SimpleStorage.sol
```

```text
script/
```

Contains deployment and interaction scripts.

Example:

```text
script/DeploySimpleStorage.s.sol
```

```text
test/
```

Contains Solidity tests.

Example:

```text
test/SimpleStorageTest.t.sol
```

```text
lib/
```

Contains dependencies such as `forge-std`.

```text
foundry.toml
```

Contains Foundry project configuration.

---

## Foundry Testing

Our test contract:

```solidity
contract SimpleStorageTest is Test {
    SimpleStorage simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }
}
```

### `is Test`

```solidity
contract SimpleStorageTest is Test
```

means `SimpleStorageTest` inherits Foundry's `Test` contract.

This gives us testing utilities such as:

```solidity
assertEq(...)
```

and Foundry cheatcodes through:

```solidity
vm
```

---

## `setUp()`

```solidity
function setUp() public {
    simpleStorage = new SimpleStorage();
}
```

`setUp()` runs before each test.

It gives each test a clean starting state.

For every test Foundry effectively does:

```text
deploy fresh SimpleStorage
        ↓
run test
```

`new SimpleStorage()` deploys a new contract instance.

---

## SimpleStorage Test

```solidity
function testStoreAndRetrieve() public {
    simpleStorage.store(7);

    uint256 expectedValue = 7;
    uint256 actualValue = simpleStorage.retrieve();

    assertEq(actualValue, expectedValue);
}
```

Flow:

```text
SimpleStorage deployed
        ↓
store(7)
        ↓
myFavoriteNumber = 7
        ↓
retrieve()
        ↓
actualValue = 7
        ↓
expectedValue = 7
        ↓
assertEq(7, 7)
        ↓
PASS
```

### `assertEq()`

```solidity
assertEq(actualValue, expectedValue);
```

checks whether the two values are equal.

If:

```text
actual == expected
```

the test passes.

Otherwise it fails.

---

## Important Mental Model

```text
Foundry = complete Solidity development toolkit

Forge = build + test + scripts

Anvil = local Ethereum blockchain

Cast = command-line blockchain interaction
```

And:

```text
src/     = what the contract does
script/  = how we deploy/interact with it
test/    = how we prove it works
```

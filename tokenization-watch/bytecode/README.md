# Reading unverified contracts from their bytecode: ArCoin worked example

Written 2026-12-17, after the 2026-12-08 meeting. The question from that
meeting: when a token's implementation contract is not published, can an
outside observer still work out what changed and what to test?

This note records what was done, in order, with the result of each step. All
scripts and outputs are in this folder. Everything here reads public data.
Nothing was signed or sent to the chain.

## Short answer

Yes, for the questions we care about. For ArCoin, bytecode alone gave:

- the name and argument types of nearly every function: 62 of 62 in the
  token and 717 of 724 across the 19 service implementations;
- the list of other contracts each one calls, which shows which rules are
  enforced;
- an exact, function-by-function difference between implementation versions;
- a set of tests derived from those function lists, which were then run at
  past blocks.

What bytecode does not give is the original source text: variable names,
comments, and internal function names are gone. We did not need them.

## Five findings that affect the paper

**1. Most holders can transfer to another registered holder. Only the largest
holder cannot.** At block 26029684 (the block cited in the paper), the token's
own pre-check function was called for all 25 holders. 24 of 25 returned
`Valid` for a transfer to another registered holder, and a simulated
`transfer` returned true. The largest holder (`0x0962…7099`, 91.3% of supply)
returned `Tokens Locked` for every recipient. Its investor record was locked
on 2024-05-24 by an issuer-role account (`0x1709…29a3`). The paper's test 1
is correct as written, but it tests the one locked holder. It does not show
that holders in general lack the ability to start a transfer. Also, the
recipient used in that test (`0xb6ff…1401`) is registered as a platform
wallet, not an ordinary holder.

**2. The lock on the largest holder happened with no code change.** The token
implementation did not change between 2022-12-30 and today. The lock is a
record in a separate contract (the lock manager). A monitor that only watches
the implementation address would miss it.

**3. The 2022-12-26 upgrade broke all transfers for four days.** The second
implementation called the compliance contract with a 5-argument function that
the compliance contract does not have. Simulated at block 16280000, every
`transfer` and `transferFrom` reverts with no message, for every caller.
Issuing, burning and seizing still worked. On 2022-12-30 a third
implementation went in that is the 2021 code plus one added safety check.

**4. Authority changed last week, again with no code change.** On 2026-12-09
the token was paused for about 44 hours. In that window the master account
removed the issuer role from 8 addresses and pointed the "transaction relayer"
service at a new contract of a newer design. The token was unpaused on
2026-12-10.

**5. Holder-to-holder transfers were allowed in the 2020 contract and are
still allowed now. What changed is everything around them.** The first ArCoin
(symbol ARCA, TokenSoft ERC-1404, published source) ran from 2020-06-18 to
2021-09-21 and was never upgraded. Every whitelisted holder could transfer to
every other whitelisted holder. In August 2021 the fund moved to a new
contract (symbol RCOIN) on Securitize's DS Protocol: one token contract plus
11 service contracts, each behind its own upgradeable proxy, none with
published source. The new design adds a per-investor lock, a seize function,
and a pause that was assigned from the first day. Step 12 has the comparison.

## The process, step by step

Setup: `pip install -r requirements.txt` (two packages: `evmole` for
selector and type recovery, `pycryptodome` for keccak hashing).

### Step 1. Find the implementation history

The proxy `0x2527…bca9` is verified and tiny (593 bytes). Its four functions
are `owner`, `target`, `setOwner`, `setTarget`. The implementation address is
in storage slot 1, not in the standard upgrade slot, so common proxy
detectors report nothing.

Two methods were used and they agree:

- read storage slot 1 at past blocks and bisect to each change;
- read the proxy's `TargetSet` events (Blockscout, then confirmed on Etherscan).

| From | Block | Implementation | Size | Published source |
|---|---|---|---|---|
| 2021-08-19 | 13058485 | `0x86fe1215…e534` | 19,077 bytes | none |
| 2022-12-26 | 16270955 | `0xc65f092b…125a` | 19,321 bytes | none |
| 2022-12-30 | 16299836 | `0xeb9b9d0a…7e90` | 19,169 bytes | none |

The proxy was created on 2021-08-19. The 2020 ArCoin contract is a different
address. It is covered in step 12.

Script: `fetch_token.py` (downloads the three bytecodes, their libraries, and
all 1,006 logs and 341 transactions of the proxy).

### Step 2. Recover the function list from each bytecode

Every public function starts with a 4-byte identifier that the contract
compares against the incoming call. `evmole` reads those comparisons and also
watches how each function reads its input, which gives the argument types and
whether the function can change state.

A 4-byte identifier is a hash of the function's name and types. A public
database (Sourcify's signature database) maps known identifiers back to names.

Result for the current implementation: 62 functions, all 62 named. Examples:
`seize(address,address,uint256,string)`, `burn(address,uint256,string)`,
`issueTokensCustom(...)`, `pause()`, `setDSService(uint256,address)`,
`preTransferCheck(address,address,uint256)`.

Those names identified the code family: Securitize DS Protocol.

Script: `analyze.py code/impl3.hex` writes `code/impl3.analysis.json`.

### Step 3. Check how accurate step 2 is

The same extraction was run on five contracts whose source is published,
then compared with their real interfaces.

| Contract | Functions in real interface | Found | Wrong extras | Names right | Argument types exactly right |
|---|---|---|---|---|---|
| USDC FiatTokenV2_2 | 55 | 55 | 0 | 55 | 44 |
| USDC FiatTokenV1 | 31 | 31 | 0 | 31 | 30 |
| USDT | 32 | 32 | 0 | 32 | 32 |
| TokenSoftToken (2020 ArCoin) | 57 | 57 | 0 | 57 | 55 |
| GMToken (Ondo) | 34 | 34 | 0 | 34 | 24 |

Every type mismatch is between types that look identical on the wire
(`bytes32` read as `uint256`, `string` read as `bytes`). The signature
database gives the right type whenever the name is known.

### Step 4. Read the text and events stored in the bytecode

Error messages and event identifiers are stored as constants. `analyze.py`
lists them. The token emits `Seize`, `Burn`, `Pause`, `Unpause`,
`DSServiceSet`, `OmnibusSeize`, among others. Its messages include
`Insufficient trust level` and `Not enough allowance`.

One caution: the compiler sometimes stores a message bit-shifted to save
space. `Tokens Locked` is stored that way in the compliance contract, so a
plain text search does not find it. Calling the function does.

### Step 5. Compare versions instruction by instruction

`diffops.py` turns each bytecode into a list of instructions, replaces jump
addresses with a placeholder (they move whenever code is inserted), and
compares the lists.

Implementation 1 to implementation 3: 99.5% identical. Two real differences:

- the address of a linked library changed (see step 6);
- one function gained a check that the contract is not already initialized.

Implementation 3 to implementation 2 (the four-day version): two extra
constants (`TOKEN_REALLOCATOR`, `TRANSACTION_RELAYER`), and the call to the
compliance contract changed from `validateTransfer(address,address,uint256)`
to `validateTransfer(address,address,uint256,bool,uint256)`.

Command: `python diffops.py code/impl1.hex code/impl3.hex -v`

### Step 6. Follow the contracts that the implementation depends on

The token bytecode contains a hard-coded 20-byte address that it calls with
`DELEGATECALL`. That is a linked library holding the issue, burn, seize and
transfer bookkeeping. Each implementation points at its own copy. The three
copies are identical apart from their own address.

The function `getDSService(uint256)` showed that the token looks up other
contracts by number. The token's `DSServiceSet` events list them. Each service
is its own proxy, so the same steps were repeated on each one.

| Service | Proxy | Implementations over time | Published source |
|---|---|---|---|
| Trust (roles) | `0x55650d43…794f` | 1 | none |
| Registry (investors, wallets) | `0xe13754c2…eecc` | 1 | none |
| Compliance (transfer rules) | `0x3535dd2e…9b89` | 2 (changed 2021-09-20) | none |
| Compliance settings | `0xf2cb6c8b…82d6` | 2 (changed 2021-09-20) | none |
| Wallet manager | `0x2ad8de90…5d6c` | 1 | none |
| Lock manager | `0x2f46ca57…bd08` | 1 | none |
| Token issuer | `0x1dc0cdc5…f585` | 2 (changed 2024-04-08) | none |
| Wallet registrar | `0x2e53d0f6…7822` | 1 | none |
| Omnibus controller | `0x554bf70a…2a90` | 4 (last 2022-12-27) | none |
| Token reallocator | `0x6b04967d…da8a` | 1 (added 2022-08-04) | none |
| Transaction relayer | `0xb0c9b5d4…290a`, then `0x1401a58c…a06a` | 2, then a new contract on 2026-12-09 | none |

Across the 19 service implementations, 717 of 724 function identifiers
resolved to names. The 7 functions of the linked library did not: they are
internal to Securitize's build and nobody has published their signatures.

The compliance change on 2021-09-20 is large: 16,818 bytes down to 7,181. The
first version had functions for US, EU and Japan investor counts. The second
has none of them. Listing the outside calls the second version makes, in code
order, gives its rule sequence: paused check, balance check, transferable
tokens from the lock manager, wallet type, investor lookup in the registry,
authorized securities cap. The settings contract still stores a 365-day US
lock period, but the current compliance code never reads it.

Script: `graph.py` writes `graph.json`.

### Step 7. Turn the function lists into tests

Two kinds of test came directly from the recovered names.

**Transfer pre-check for every holder.** The token has a read-only function
`preTransferCheck(from, to, value)` that returns a code and a reason. It was
called for each of the 25 holders against three recipients: another holder,
the address most transfers go to, and an unregistered address.

| Sender | To another holder | To an unregistered address |
|---|---|---|
| 24 holders | `0: Valid` | `20: Wallet not in registry Service` |
| Largest holder `0x0962…7099` | `16: Tokens Locked` | `16: Tokens Locked` |

Script: `matrix.py 26029684` writes `matrix_26029684.json`.

**Who can call what.** Each state-changing function was simulated from five
kinds of caller. A simulation (`eth_call`) lets any address be the sender, so
no keys are needed. Results at block 26029684:

| Action | Stranger | Holder | Exchange role | Issuer role | Master role |
|---|---|---|---|---|---|
| `transfer` (own tokens) | n/a | yes | n/a | n/a | n/a |
| `approve` | yes | yes | yes | yes | yes |
| `issueTokens`, `burn`, `seize`, `pause` | no | no | no | yes | yes |
| lock or unlock an investor | no | no | no | yes | yes |
| register an investor or add a wallet | no | no | yes | yes | yes |
| add a platform wallet | no | no | no | yes | yes |
| change compliance settings | no | no | no | yes | yes |
| grant or remove a role | no | no | no | yes | yes |
| replace a service contract (`setDSService`) | no | no | no | no | yes |
| replace the implementation (`setTarget`) | no | no | no | no | yes |

`approve` succeeds for anyone, which matches the paper's test 2.

The master role and the owner of every proxy are the same address,
`0xb053…2b65`. It has no contract code, so it is an ordinary account and not
an on-chain multisig. It also deployed the current implementation.

Script: `probe.py <block>` writes `probe_<block>.json`.

### Step 8. Rerun the tests under each implementation

The same simulation was run at one block under each implementation, using
holders that existed at that time.

| Block | Implementation | Differences from block 26029684 |
|---|---|---|
| 16270000 | 1 | none, apart from the investor lock not existing yet |
| 16280000 | 2 | `transfer` and `transferFrom` revert with no message for every caller |
| 16400000 | 3 | none, apart from the investor lock not existing yet |
| 26650000 | 3 | none |

This is the test that found finding 3. The instruction comparison in step 5
explains it: implementation 2 calls a function the compliance contract lacks.

### Step 9. Compare with what actually happened on chain

The proxy's 341 transactions show which powers were used.

- Issuing: 284 calls. Burning: 15 calls. All from issuer-role accounts.
- Holder transfers: 20 calls from 2021 to 2026. 18 succeeded, 2 failed.
  15 of the 18 went to one address, `0xf0b9…be9e`, which is a registered
  investor wallet that we have not labeled. 2 went to the platform wallet.
- `seize` was never called.
- `pause` was called once, on 2026-12-09.

The role history comes from the trust contract's events: 30 events, with 8
issuer-role removals on 2026-12-09 at blocks 26589509 to 26589518.

Two issuer-role accounts (`0xcdc0…ddbb`, `0x1709…29a3`) now carry a 23-byte
delegation to MetaMask's `EIP7702StatelessDeleGator` contract. They are no
longer plain single-key accounts.

Output: `token_timeline.json`.

### Step 10. Cross-check on Etherscan

Etherscan's free keyless endpoint (`es.py`) was used to confirm:

- the three `TargetSet` events match step 1;
- all 22 implementation contracts and the library return an empty contract
  name, meaning no published source;
- the sender of the 2024-05-24 lock transaction
  (`0x9a7de58a…250a`) is `0x1709…29a3`.

Output: `etherscan_check.json`.

### Step 11. Run a decompiler

`heimdall` (open source, release 0.9.3, which reports itself as 0.9.2) was run on the three token implementations,
the library, both compliance versions, the lock manager and the trust
contract. It turns bytecode into rough Solidity-like text. Each contract took
a few seconds. Output is in `decompiled/`.

Command: `heimdall decompile code/impl3.hex -d --include-sol -o out/`

What it added:

- **The compliance rule order, with the comparisons.** The decompiled
  `preTransferCheck` of the current compliance contract reads, in order:
  token paused; sender balance below the amount (code 15); sender wallet type
  compared with `PLATFORM`; transferable tokens from the lock manager at the
  current time below the amount; recipient wallet type compared with
  `PLATFORM`; recipient looked up in the registry. This matches the order
  found in step 6 and the reason codes seen in step 7.
- **Direct confirmation of finding 3.** In `decompiled/impl3.sol`, `transfer`
  calls the compliance contract with identifier `c6946a12` (the 3-argument
  `validateTransfer`). In `decompiled/impl2.sol` the same line uses `d794eb76`
  (the 5-argument one). The rest of the two functions is identical.

What it does not give: clean code. Branches are flattened into one sequence,
some call arguments are dropped, and some error messages are attached to the
wrong line. It is good for reading call order, storage writes and events. It
is not a substitute for running the tests.

### Step 12. The 2020 contract, for the lifetime comparison

The first ArCoin is the proxy `0x62A6738d…6C64` (symbol ARCA). Its
implementation `0x43C39837…aDD0` is published as `TokenSoftToken`. The
implementation slot holds the same address at every block checked from 2020 to
today, so it was never upgraded.

Its life, from 213 events and 140 transactions:

- 2020-06-18: created. Transfers from whitelist 1 to whitelist 1 were enabled
  the same day.
- 31 mints, 33 burns, 49 whitelist additions, 17 wallet-to-wallet transfers.
- 2021-09-21: a new account was given the pauser and burner roles, burned the
  remaining balances (18 burns in the last two days) and paused the contract.
  Supply is now 0.

The same two tests were run at three dates (`arca2020.py <block>`).

**Could a holder transfer to another holder?**

| Date (block) | Holders | On the whitelist | Transfers among whitelisted holders that pass |
|---|---|---|---|
| 2020-10-06 (11000000) | 17 | 3 | 3 of 3 |
| 2021-03-08 (12000000) | 19 | 12 | 12 of 12 |
| 2021-09-10 (13200000) | 18 | 15 | 15 of 15 |

So Prof. Kim's recollection is right: the first deployment let a whitelisted
holder send to another whitelisted holder. One thing we did not expect: tokens
were minted to wallets before those wallets were whitelisted. In October 2020,
14 of 17 holders (17.6% of supply) were not yet on the whitelist and could not
transfer until added.

**Who could do what, 2020 contract compared with the current one.**

| Power | 2020 contract (TokenSoft) | Current contract (Securitize) |
|---|---|---|
| Holder sends to another approved holder | yes, if both whitelisted | yes, if both registered and the sender is not locked |
| `approve` by anyone | yes | yes |
| Issue tokens | minter role | issuer or master role |
| Remove tokens from a holder | burner role (`burn` from any address) | issuer or master role (`burn`, and `seize` to another wallet) |
| Forced transfer between wallets | `revoke` exists, but the revoker role was never given to anyone | `seize`, available to issuer and master from the start |
| Freeze one investor | remove from whitelist (whitelister role) | `lockInvestor` (issuer or master role) |
| Pause everything | pauser role, assigned only on the last day | issuer or master role, from the start |
| Change the transfer rules | whitelister role (whitelist pair switch) | issuer or master role (settings), master (swap the compliance contract) |
| Hand out roles | owner | issuer or master role |
| Replace the code | owner | master, for the token and each of the 11 services |
| Source published | yes | no |
| Times the code was replaced | 0 in 15 months | 2 for the token and 7 across services in 5 years, plus one service swapped for a new contract |

In 2020 the owner, the whitelister and the minter-burner were distinct roles.
No account held the pause or forced-transfer role until the last day. In the
current design one issuer role covers issuing, burning, seizing, locking,
pausing, settings and role assignment.

Outputs: `arca2020_11000000.json`, `arca2020_12000000.json`,
`arca2020_13200000.json`.

### Step 13. Ondo tokenized stocks, for contrast

Checked: NVDAon, TSLAon, SPYon and AAPLon on Ethereum, then every token
Ondo's factory deployed on Ethereum (644), then NVDAon on the four other
chains. The four addresses match Ondo's published list
(`ondo_official_token_list.csv`, 484 tokens, linked from
docs.ondo.finance/addresses).

Nothing had to be reverse-engineered. Every contract in the chain has
published source, so the source was read directly and the tests confirm it.

**Structure.** Each token is a small proxy that reads its code address from
one shared beacon (`0x985462c9…1598`). The code is `GMToken`. All 644 tokens
use the same beacon, the same compliance contract, the same pause contract
and the same admin. One beacon upgrade changes all of them. The beacon has
no upgrade event on Ethereum, BNB Smart Chain or HyperEVM.

**The transfer rule.** The transfer hook checks that the token is not paused,
then asks the compliance contract about the sender, the recipient and the
caller. The compliance contract checks two lists: a blocklist run by Ondo and
a sanctions list. There is no allowlist.

Tests (`ondo_probe.py`):

- A holder sending 1 unit to an address that was never used succeeds.
- A holder sending to a blocked wallet reverts.
- Ondo keeps an identity registry for minting. Of the 50 largest NVDAon
  holders, 2 are in it. Unregistered wallets in the top 50 hold 54% of
  supply. They include three Uniswap pools and a bridge contract.

So these are not soulbound, not allowlisted, and not held back by
withholding keys. They are open ERC-20 tokens with a deny list. Identity is
checked only at mint and redeem: `mintWithAttestation` looks the caller up
in the registry and reverts with `UserNotRegistered`, then checks a quote
signed by one Ondo key. Ondo's documents say the same: the tokens are sold
under Regulation S to non-US persons after KYC, and are "generally
transferable outside the US". The documents do not mention the blocklist,
the sanctions list or the pause.

**Who can do what on Ethereum** (simulated at the latest block; multisig
thresholds read from each Safe):

| Action | Who can | Delay |
|---|---|---|
| Send to any wallet not on a list | any holder | none |
| Mint through the normal flow | registered user with a quote signed by one Ondo key | none |
| Mint directly (`adminProcessMint`) | 4-of-7 multisig | none |
| Block or unblock a wallet | 1-of-2 multisig. One signer is a single key, the other a 2-of-6 multisig | none |
| Pause one token or all tokens | 1-of-9 multisig | none |
| Unpause | 4-of-7 multisig | none |
| Replace the blocklist or sanctions list | 3-of-5 multisig | none |
| Burn from a holder | nobody. No token has a burner | |
| Appoint a burner | timelock | 2 hours |
| Replace the code of every token | timelock | 2 hours |

The timelock: the 4-of-7 multisig proposes. The 1-of-9 multisig or one
automation key executes, and either can cancel. A 5-of-9 multisig holds the
timelock's admin role, so it can appoint new proposers without delay. The
five multisigs have 20 distinct signer keys. Two keys sign on all four main
ones. All signers are plain accounts with no public label.

The fastest route to taking a holder's tokens is: 4 of 7 propose a burner,
wait 2 hours, execute, burn. A holder watching the timelock gets 2 hours of
notice. ArCoin's issuer needs one transaction and gives none.

The cross-chain bridge contract is also a minter. Its owner contract is run
by the same 4-of-7 multisig with no timelock.

**Powers actually used** (Ethereum, launch to 2026-12-17):

- Blocklist: 83 add or remove transactions, 140 wallets blocked now. 63 of
  the 83 were sent by the single key. None of the 140 holds any Ondo stock
  token today, so nothing is frozen.
- Pause: never used.
- Burner role: never granted on any of the 644 tokens.
- Timelock: 204 operations executed. 196 were role grants and revokes
  (151 gave a contract the minter role). None was a code upgrade. One was a
  direct mint of 7.6 GRNDon on 2025-12-22.
- Token code: never changed.

**The sanctions list is frozen.** It is the Chainalysis sanctions oracle
(`0x40C57923…C8fb`; the contract names itself and Chainalysis's page lists
the address). Chainalysis states the oracle is no longer maintained and was
last updated 2026-03-18. The last on-chain addition is that date. Sanctions
added after that date are covered only if Ondo adds them to its blocklist.

**Other chains** (`ondo_chain.py`, NVDAon):

| Chain | Design | Sanctions list | Differences |
|---|---|---|---|
| BNB Smart Chain | same: beacon, 2-hour timelock, 4-of-7, 1-of-9, 1-of-2 | same Chainalysis oracle | separate blocklist contract |
| HyperEVM | same | none set | bridged supply only (3.9 tokens) |
| Robinhood Chain | same | none set | bridged supply only (110 tokens) |
| Solana | Token-2022 mint | none on-chain | see below |

On every EVM chain: no burner, not paused, and a transfer between two
unknown wallets passes the compliance check.

Solana: the mint has a freeze authority (a Squads multisig vault; its
account reads as 3 of 8, no time lock) and a pause switch. There is no
permanent-delegate extension, so nobody can move a holder's tokens. New
accounts start unfrozen. A transfer-hook slot exists with no program set;
its authority can set one later. The mint authority belongs to Ondo's
program.

**Compared with ArCoin:**

| | ArCoin today | Ondo stock tokens |
|---|---|---|
| Who may hold | registered investors only | anyone not on a deny list |
| Source published | no | yes, every contract |
| Take tokens from a holder | issuer role, one transaction | 4-of-7 multisig, after 2 hours |
| Freeze one holder | issuer role | one key, immediately |
| Freeze everyone | issuer role | any 1 of 9 signers |
| Top authority | one account with no code | multisigs behind a 2-hour timelock |
| Code changes | 2 token upgrades, 7 service upgrades | none |

Scripts: `ondo_probe.py`, `ondo_chain.py`. The event, registry and
all-token reads ran as one-off commands; their outputs are saved as
`ondo_*.json`.

## What did not work

- **Etherscan website.** The site showed a bot check that did not clear. It
  was not bypassed. The website's decompiler and similar-contract search were
  therefore not used.
- **Etherscan keyless endpoint.** It has a shared hourly cap that was already
  used up on the first tries. It worked an hour later. A free API key removes
  this limit.
- **Event logs from the public Tenderly node.** It now limits log queries to
  1,500 blocks. Blockscout's keyless API was used for logs instead.

## Limits of the method

- Names come from a database of signatures that someone published before.
  This worked because Securitize's interfaces are public elsewhere. A
  function nobody has published shows up as a bare identifier with argument
  types (7 of 724 in the services, and all 7 in the library).
- The tests use one small value and fixed addresses. A pass for 1 unit does
  not prove a pass for every amount.
- The decompiled text in step 11 shows the comparisons between outside calls,
  but it flattens branches. Which branch leads to which result was confirmed
  by the tests, not by the text alone.
- Storage bisection can miss a value that changes and changes back inside one
  sampling interval. For the token proxy the event log rules that out. For
  the service proxies only events were used.
- The claim that the 2022-12-26 version broke transfers rests on simulation at
  one block (16280000). No holder attempted a transfer in those four days.

## What a monitor should watch

For a token built this way, an implementation change is one of five kinds of
change. A monitor should watch all five and rerun `matrix.py` and `probe.py`
after any of them.

1. `TargetSet` on the token proxy and on every service proxy.
2. `DSServiceSet` on the token (a service swapped for another contract).
3. Role added or removed in the trust contract.
4. Lock events in the lock manager, and pause or unpause on the token.
5. Setting changes in the compliance settings contract.

After a code change, the report is: functions added or removed, outside calls
added or removed, and test results that differ from the previous run.

## Next steps

- Decide how to revise the ArCoin test and wording in the paper (finding 1).
- Run the same steps on USDC and USDT. Their implementations are published,
  so they serve as a check on the method.
- Run the same steps on BCAP.
- Label `0xf0b9…be9e`.

## Files

| File | Purpose |
|---|---|
| `fetch_token.py` | Download implementations, libraries, logs, transactions |
| `analyze.py` | Functions, argument types, messages, events, storage from a bytecode file |
| `diffops.py` | Instruction-level comparison of two bytecode files |
| `graph.py` | Service contracts, their proxies, implementations and libraries |
| `matrix.py` | Transfer pre-check for every holder at a block |
| `probe.py` | Who-can-call-what simulation at a block |
| `arca2020.py` | Both tests for the 2020 contract at a block |
| `ondo_probe.py` | Open-transfer test and who-can-call-what for NVDAon |
| `ondo_chain.py`, `evmchain.py` | Same reads for an Ondo token on another EVM chain |
| `rpc.py`, `bs.py`, `es.py` | Clients for the Tenderly node, Blockscout, Etherscan |
| `code/` | Bytecode of every contract examined, with its analysis file |
| `decompiled/` | `heimdall` output for eight of the contracts |
| `*.json` | Outputs named in the steps above |

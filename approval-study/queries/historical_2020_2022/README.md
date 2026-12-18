# Rolling approvals, 2020 to 2026

When a wallet approves a Uniswap or SushiSwap contract to spend a token, how
often is the approval unlimited? This page answers that in rolling windows
of 1, 3 and 6 months, from May 2020 to February 2026.

| Section | What it shows |
|---|---|
| [1. Rolling windows by contract](#1-rolling-windows-by-contract) | The main series |
| [2. Rolling windows by token](#2-rolling-windows-by-token) | The same windows, split by the token approved |
| [3. The same wallet over time](#3-the-same-wallet-over-time) | Whether a wallet keeps the same kind of approval |

## Data source

Google's public Ethereum dataset in BigQuery
(`bigquery-public-data.crypto_ethereum`). We copied every token approval
event from May 2020 to February 2026, about 353 million events, and kept the
ones made to Uniswap and SushiSwap contracts.

## Rules used in every table

| Term | Meaning |
|---|---|
| Unlimited | The approved amount is at least 2^255. In practice this is the largest amount the token allows. |
| Direct approval | The wallet itself sent the approval transaction to the token. Only these are counted. Approvals made by a signed message inside a trade are left out. |
| Wallets counted | Smart contracts are removed. So are wallets whose number of approvals is more than 3 standard deviations above the average. |
| Zero amounts | An approval of zero removes a permission. It is never counted. |

---

## 1. Rolling windows by contract

### The query in plain English

1. Take every direct approval, of any token, to a Uniswap or SushiSwap
   contract.
2. Put each approval in a contract group: the Uniswap V2 routers, the
   Uniswap V3 routers, Permit2, or SushiSwap.
3. For each group and each month, look back over the last 1, 3 or 6 months.
4. Count the wallets that approved the group in that window.
5. Report the share of those wallets with at least one unlimited approval.

A window is named by its last month. The 3 month window for June covers
April, May and June. Windows overlap.

### Result

Share unlimited in the 3 month window ending in each month, percent of
wallets.

| Window ending | Uniswap V2 routers | Uniswap V3 routers | Permit2 | SushiSwap |
|---|---|---|---|---|
| Dec 2020 | 96.8 | not live | not live | 97.2 |
| Jul 2021 | 97.0 | 96.5 | not live | 97.4 |
| Jan 2022 | 98.1 | 98.6 | not live | 98.8 |
| Feb 2023 | 93.2 | 98.2 | 97.1 | 96.9 |
| Jun 2023 | 68.3 | 64.4 | 58.9 | 39.9 |
| Dec 2023 | 62.3 | 49.5 | 68.0 | 30.3 |
| Jun 2024 | 55.0 | 54.0 | 73.3 | 5.9 |
| Jan 2025 | 70.3 | 63.7 | 83.4 | 31.1 |
| Jun 2025 | 66.5 | 27.7 | 80.7 | 6.8 |
| Feb 2026 | 82.9 | 47.8 | 84.1 | 23.1 |

Permit2 is the contract the Uniswap interface has sent users to since late
2022. It is the column that describes the typical Uniswap user from 2023 on.

### Files

| | |
|---|---|
| Query | [`14_windows_by_contract.sql`](./14_windows_by_contract.sql) |
| Full result | [`historical_rolling_windows_by_contract.csv`](../../datasets/analysis/historical_rolling_windows_by_contract.csv), every month and all three window lengths |

---

## 2. Rolling windows by token

### The query in plain English

The same steps as section 1, with one change. Approvals are grouped by the
token approved and by protocol, in place of the contract group. The token
groups are USDC, USDT, DAI, WETH and all other tokens.

### Result

Share unlimited in the 3 month window ending in each month, percent of
wallets.

**Uniswap contracts**

| Window ending | USDC | USDT | DAI | WETH | Other tokens |
|---|---|---|---|---|---|
| Dec 2020 | 99.2 | 99.2 | 99.1 | 98.5 | 96.1 |
| Jul 2021 | 99.1 | 99.3 | 98.2 | 98.5 | 96.5 |
| Jan 2022 | 98.5 | 99.4 | 97.1 | 99.3 | 98.3 |
| Feb 2023 | 96.5 | 96.9 | 95.0 | 96.1 | 97.0 |
| Jun 2023 | 38.3 | 48.2 | 35.4 | 51.3 | 63.3 |
| Dec 2023 | 54.9 | 60.5 | 56.3 | 64.6 | 67.4 |
| Jun 2024 | 65.5 | 67.0 | 59.7 | 69.7 | 72.0 |
| Jan 2025 | 78.9 | 77.3 | 58.2 | 82.9 | 82.2 |
| Jun 2025 | 76.0 | 74.2 | 48.3 | 78.8 | 77.0 |
| Feb 2026 | 79.6 | 84.8 | 84.6 | 92.8 | 80.7 |

**SushiSwap contracts**

| Window ending | USDC | USDT | DAI | WETH | Other tokens |
|---|---|---|---|---|---|
| Dec 2020 | 98.1 | 98.5 | 98.0 | 97.8 | 96.8 |
| Jul 2021 | 98.9 | 98.7 | 98.9 | 98.8 | 96.8 |
| Jan 2022 | 99.0 | 99.3 | 99.5 | 98.8 | 98.6 |
| Feb 2023 | 96.6 | 97.4 | 96.3 | 97.4 | 96.6 |
| Jun 2023 | 27.0 | 36.7 | few | few | 40.8 |
| Dec 2023 | 28.5 | 33.9 | few | few | 29.5 |
| Jun 2024 | 6.5 | 6.5 | 16.5 | 6.8 | 5.1 |
| Jan 2025 | few | few | few | few | few |
| Jun 2025 | 6.5 | 10.5 | few | 6.6 | 5.8 |
| Feb 2026 | 24.9 | 29.6 | 55.1 | 14.5 | 29.5 |

"few" marks a window with fewer than 500 wallets. The figures are in the
file.

### Files

| | |
|---|---|
| Query | [`12_token_split_windows.sql`](./12_token_split_windows.sql) |
| Full result | [`historical_rolling_windows_by_token.csv`](../../datasets/analysis/historical_rolling_windows_by_token.csv), every month and all three window lengths |

---

## 3. The same wallet over time

### The query in plain English

1. Take the same direct approvals as in section 1.
2. Cut the calendar into fixed blocks of 1, 3 or 6 months, starting in May
   2020. These blocks do not overlap.
3. For each wallet and token, label each block in which the wallet approved:
   - **Unlimited**: every approval in the block was unlimited.
   - **Exact**: every approval in the block was a specific amount.
   - **Mixed**: the block has both.
4. Pair each block with the next block in which the same wallet approved the
   same token.
5. Count the pairs by label before and label after.

Each pair is placed in one of three groups: both blocks before March 2023,
both after March 2023, or one on each side.

### Result

Uniswap contracts, 3 month blocks, same wallet and same token (USDC, USDT,
DAI or WETH).

| | Before March 2023 | After March 2023 |
|---|---|---|
| Pairs of blocks | 83,491 | 132,861 |
| Of pairs that start unlimited: stay unlimited | 98.6% | 79.0% |
| Of pairs that start exact: stay exact | 50.4% | 65.5% |
| Of all pairs: the label changed | 2.8% | 33.6% |
| Of all pairs: exact, then unlimited | 1.0% | 24.6% |
| Of all pairs: unlimited, then exact | 1.2% | 2.7% |

For pairs with one block on each side of March 2023:

| | Pairs | Unlimited, then exact |
|---|---|---|
| Uniswap contracts | 144,616 | 32.5% |
| SushiSwap contracts | 1,417 | 81.2% |

One caution when reading this table. A wallet that approves an exact amount
must approve again for its next trade. A wallet with an unlimited approval
does not. Wallets that approve exact amounts therefore appear more often
among repeat approvals.

### Files

| | |
|---|---|
| Query | [`13_within_wallet_stability.sql`](./13_within_wallet_stability.sql) |
| Full result | [`historical_within_wallet_stability.csv`](../../datasets/analysis/historical_within_wallet_stability.csv), with 1 and 6 month blocks, and a version that pools all of a wallet's tokens |

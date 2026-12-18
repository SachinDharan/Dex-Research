# Datasets

Complete, analysis-ready exports of the study's data. Everything here is a
plain CSV (some gzip-compressed, some split into parts to stay under GitHub's
file-size limits). The easiest way to read any table:

```python
from load import load          # load.py in this folder; requires pandas
df = load("uniswap_outstanding_allowances")
```

`python load.py` prints every available table name. Reading without the
helper also works: `pd.read_csv(...)` opens `.csv` and `.csv.gz` alike, and a
table split into `name.part1.csv`, `name.part2.csv`, ... is one logical table
— each part repeats the header, so concatenate them:

```python
import glob, pandas as pd
df = pd.concat((pd.read_csv(p) for p in sorted(glob.glob("analysis/uniswap_outstanding_allowances.part*.csv"))),
               ignore_index=True)
```

The study covers four protocols on Ethereum, each with the same file set:
Uniswap (`uniswap_*`), SushiSwap (`sushi_*`), Aave (`aave_*`), and
Compound (`compound_*`).

## `analysis/` — computed results

| Table (per protocol) | One row per | Contents |
|---|---|---|
| `*_outstanding_allowances` | wallet + token + spender | The **most recent** approval for each combination as of the study window's end — amount, whether unlimited, whether revoked — plus the full cost of the transaction that set it (see fee columns below). |
| `*_wallet_features` | wallet | Behavioral summary: transaction counts, active days/months, gas spent, volume, approval habits, and the bot-classification flags with the signals behind them. |
| `*_monthly` | calendar month | Counts of the protocol's core actions and of approvals (total / unlimited / revocations) per month. |
| `*_decile_metrics` | activity decile | Wallets ranked by activity and cut into ten buckets; medians per bucket. |
| `*_default_vs_deliberate` | spender pair | Same wallet + token approving two different apps: shows the app's interface, not the wallet, decides unlimited-vs-exact. |

Protocol-specific extras: `aave_outstanding_delegation` (credit delegation,
same shape as allowances), `compound_outstanding_allow` (Compound's binary
manager permission), `sushi_wallet_cohorts` (features + cohort label),
`sushi_searcher_contracts` and `uniswap_entry_routers` /
`uniswap_broad_nov_entries` (contract-level rosters), `coinbase_transfer_rates`
(share of transactions paying the block producer directly, a bot signal).

Cross-protocol: `cross_protocol_wallets` — the 1,019 wallets present in both
the Uniswap roster and the Sushi router-entry population, with per-side
approval counts and ever-unlimited flags (see
`docs/cross_protocol_defaults.md` for the analysis built on it). `cross_protocol_reverse_grants`
— every approval grant, with block number and tx hash, of the 21 wallets that
made an exact grant on the Uniswap path and an unlimited grant on Sushi (the
rare direction of that test).

Historical approvals, May 2020 to February 2026 (`historical_*`): a longer
series built from Google's public Ethereum dataset in BigQuery, covering every
wallet that approved a Uniswap or SushiSwap spender, not only the study's
sampled wallets. Smart contracts and wallets with an approval count more than
3 standard deviations above the mean are excluded. The queries are in
`queries/historical_2020_2022/`.

| Table | One row per | Contents |
|---|---|---|
| `historical_rolling_windows` | path + month + window length | For USDC, USDT and DAI: the share of wallets whose direct approvals in the trailing 1, 3 or 6 months include an unlimited one (`pct_unlimited_direct`), and the share of wallets that used a signed permit (`pct_wallets_permit`). |
| `historical_rolling_windows_by_token` | path + token class + month + window length | The same unlimited share for direct approvals of every token, split by the token approved: USDC, USDT, DAI, WETH, or `other`. |
| `historical_approvals_by_method` | path + token class + method + year | Approval counts, wallet counts and unlimited share by how the approval happened (see below). |
| `historical_daily_2023_break` | path + day | Daily unlimited share of direct approvals, all tokens, February to May 2023. The share falls sharply between 21 and 23 March 2023. |
| `historical_rolling_windows_by_contract` | contract group + month + window length | The unlimited share for direct approvals of every token, split by the contract approved (`contract_group`). |
| `historical_rolling_windows_subset_summary` | subset + contract group + window length | The windows above that lie entirely inside a time subset: count, mean, lowest and highest unlimited share. `pct_unlimited_wallet_months` weights each month by its wallets. |
| `historical_subset_table_3month` | subset | The subset summary above as one table: mean unlimited share (percent) of the 3 month windows, one column per contract group. The row for the V3 period before EIP-1559 uses 1 month windows, because that period is two months long. `not live` = the contract did not exist yet. |
| `historical_within_wallet_stability` | unit + window length + path + era + previous state + next state | Counts of wallets moving from one approval state to the next between two consecutive active windows (`transitions`). |
| `historical_rolling_windows_v1` | month + window length | The same trailing windows for Uniswap V1, November 2018 onward. A wallet approves each token's own V1 exchange contract (`contract_group` = `uniswap_v1_exchange`). Windows after mid 2021 hold fewer than 500 wallets. |
| `historical_v1_amounts_by_period` | period | V1 wallets by approval amount around mid-May 2019. `pct_fixed_100m` is the share that approved exactly 100 million tokens (1e26 raw units), the most common amount until then; the unlimited rule below counts that amount as not unlimited. |
| `historical_permit2_monthly` | month | Monthly unlimited share of direct approvals to Permit2, any token, December 2022 to February 2026. |

Columns specific to these tables:

| Column | Meaning |
|---|---|
| `path` | `uniswap` = approvals to the Uniswap routers or to Permit2; `sushi` = approvals to the SushiSwap routers. |
| `window_end`, `window_months` | The window covers the `window_months` calendar months ending with the month of `window_end`. |
| `method` | `direct_approve`: the wallet itself called `approve()` on the token. `inside_spender_call`: the approval was recorded inside a call to the router, which is how a signed permit is used; many tokens also record an approval here on every transfer, so only USDC and DAI rows read cleanly as permits. `inside_other_contract_call`: recorded inside a call to some other contract. |
| `pct_unlimited` | An approval is unlimited when its amount is at least 2^255. A wallet counts as unlimited in a window if any of its non-zero approvals there is unlimited. |
| `contract_group` | `uniswap_v2_router` (Router01, Router02), `uniswap_v3_router` (SwapRouter and SwapRouter02; SwapRouter02 also routes V2 pools), `uniswap_universal_router`, `uniswap_permit2` (the contract Uniswap has used for approvals since late 2022, for every version including V4), `uniswap_v1_exchange`, `sushi`. Uniswap rows come first in each file. |
| `subset` | A date range. The month of each event is left out: V3 launch 2021-05-05, EIP-1559 2021-08-05, V4 launch 2025-01-31. The V4 period is a date range, not V4 trades; approvals go to Permit2 for every Uniswap version. Windows with fewer than 500 wallets are dropped. |
| `unit` | `wallet` pools every token; `wallet_token` compares a wallet only with itself on the same token (USDC, USDT, DAI, WETH). |
| `prev_state`, `next_state` | `U` = every direct approval in the window was unlimited, `E` = every one was exact, `M` = both. Windows here are fixed calendar blocks, not trailing windows. |
| `era` | `pre` = both windows end before March 2023, `post` = both start after it, `across` = the rest. |

Only `direct_approve` rows reflect an amount chosen at an approval screen. A
USDC permit always carries the trade amount and a DAI permit is always
unlimited, so permits are reported separately and never mixed into the
unlimited share.

## `raw_events/` — full event history

Every individual on-chain event the study observed, one row per event, with
per-transaction fee detail. Unlike `analysis/`, nothing is summarized: all
supplies, borrows, withdrawals, swaps, delegation changes, manager grants,
and Permit2 events appear individually.

- `uniswap_txs_broad`, `uniswap_swaps_sampled`, `sushi_swaps_all` — swap
  activity (tx-level for the broad Uniswap set; leg-level elsewhere, so a
  multi-hop trade repeats its tx_hash once per hop with identical gas columns).
- `uniswap_legs_broad` — per-hop routing detail (venue, tokens) for the broad
  Uniswap set. Carries no gas columns; join to `uniswap_txs_broad` on
  `tx_hash` for fees.
- `aave_supplies` / `aave_borrows` / `aave_delegation_events`,
  `compound_supplies` / `compound_withdraws` / `compound_allow_events`,
  `*_permit2_events` — one row per event, with fees.

Approvals are the one event type not exported raw: `analysis/` ships them in
latest-per-(wallet, token, spender) form, which is what determines a wallet's
live exposure. The complete approval history exists in the project's BigQuery
dataset — ask if you need it. That includes the 2020 to 2026 approval events
behind the `historical_*` tables (about 350 million rows).

## Fee columns (identical meaning everywhere)

| Column | Meaning |
|---|---|
| `block_number` | Ethereum block containing the transaction. |
| `gas_used` | Gas units the transaction consumed. |
| `gas_price` | **Effective** price paid per gas unit, in wei (this is what was actually charged, not a quoted cap). |
| `base_fee_per_gas` | The block's burned base fee per gas unit (EIP-1559), in wei. |
| `priority_fee_per_gas` | Realized tip to the block producer: `gas_price − base_fee_per_gas`, in wei. Zero usually means the transaction reached the builder privately. |
| `max_priority_fee_per_gas` | The tip **cap** the sender declared — an intent field; the realized tip above is what was paid. |
| `gas_cost_eth` | `gas_used × gas_price`, in ETH. |
| `eth_usd` | ETH/USD hourly close (Coinbase) at the transaction's hour. |
| `gas_cost_usd` | `gas_cost_eth × eth_usd`. |
| `coinbase_transfer_eth` | ETH paid to the block producer via direct internal transfer (out-of-band MEV payment channel). Empty means none; non-empty flags likely bot/searcher activity. |

Wei is ETH × 10⁻¹⁸; divide the per-gas columns by 10⁹ for the conventional
gwei. Amount columns (`amount_raw`) are token base units as decimal **strings**
— they overflow 64-bit integers, so parse with Python ints, not int64.

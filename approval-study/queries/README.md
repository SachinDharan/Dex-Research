# Queries

SQL templates, one subfolder per protocol arm (`queries/uniswap_v4/`, etc.),
version-controlled and reviewable. The protocol arms run on Dune. The
`historical_2020_2022/` folder runs on BigQuery (see the last section).

## Uniswap V4 — one query, three datasets

`uniswap_v4/timeline.sql` is the whole fetch in a **single Dune execution**. It
derives the qualifying swap-wallet set once (a `swaps` CTE), then returns —
tagged by `record_type` — the swaps, those wallets' ERC-20 approvals to Permit2
(18-month lookback), and their Permit2 events (study window). No wallet list is
passed in; the wallet set never leaves Dune.

`dexresearch.fetch.timeline` runs it via Dune's Execute SQL endpoint
(`dexresearch.dune_runner`), then splits the one result by `record_type`:

| `record_type`        | GCS output                                       |
| -------------------- | ------------------------------------------------ |
| `swap`               | `raw/swaps/ethereum_uniswap_v4.parquet`          |
| `erc20_approval`     | `raw/approvals/ethereum_uniswap_v4.parquet`      |
| `permit2_*`          | `raw/permit2_events/ethereum_uniswap_v4.parquet` |

### Parameters
- `{{window_start}}`   study window start, inclusive (e.g. `2025-11-01`)
- `{{window_end}}`     study window end, exclusive (e.g. `2026-03-01`)
- `{{lookback_start}}` `window_start` minus 18 months (approval lower bound)

Values are substituted into the SQL text by `dune.render_named_sql` — nothing is
saved on dune.com and there are no query ids.

## SushiSwap V2 — staged fetch, direct-approval flow

The Execute SQL plan caps executions at 2 minutes, so this arm is three small
queries run as many executions by `dexresearch.fetch.sushi_timeline` (which
loads pages straight into native BigQuery tables — no GCS/CSV intermediate):

1. `sushiswap_v2/swaps.sql` — leg-level qualifying swaps (first leg sold a
   study stablecoin, ANY output token) with `tx_to` / `evt_index` / `project` /
   `pool` / `taker` / `method_id`, so entry-router vs first-hop vs
   output-direction are post-processing flags, not fetch filters.
2. `sushiswap_v2/approvals.sql` — per (wallet batch × yearly chunk since
   Permit2 genesis 2022-11-01). Spender deliberately UNPINNED — Sushi approvals
   go to its routers, not Permit2; store `spender` raw, label downstream.
3. `sushiswap_v2/permit2_events.sql` — per wallet batch, study window; includes
   the Lockdown branch (revocations inside Permit2, e.g. revoke.cash).

Wallet batches come from the BigQuery `swaps` table after stage 1 — the wallet
set never round-trips through SQL text at full-population size.

## Legacy / other arms

Other stages (and future protocol arms once their contracts are verified) may use
the saved-query path: write `queries/<name>.sql`, save it on dune.com, record the
id in `../config/study.yaml` under `dune_queries`, and run via
`dune.run_named_query("<name>")` (saved-query CRUD via API needs an Analyst plan;
Execute SQL needs only Read scope, which is why the active arm uses it).

## Historical approvals, 2020 to 2026 — BigQuery, not Dune

`historical_2020_2022/` rebuilds the approval history from Google's public
Ethereum dataset (`bigquery-public-data.crypto_ethereum`). The folder name
keeps the range of the first fetch; the queries now run to 2026-02-28. Run
them in number order with `bq query --use_legacy_sql=false < file.sql`, billed
to `dex-research`. Results are written to `dex-research.reference`.

| File | Writes | What it does |
|---|---|---|
| `01_approvals_raw.sql` | `approvals_2020_2022_raw` | Every ERC-20 Approval event, 2020-05-01 to 2022-10-31, all tokens, wallets and spenders. Scans about 768 GB. |
| `05_approvals_raw_2022_2026.sql` | `approvals_2022_2026_raw` | The same fetch for 2022-11-01 to 2026-02-28, loaded in two date ranges. Scans about 1.85 TB in total. |
| `02_…`, `07_approvals_routers….sql` | `approvals_2020_2022_routers`, `approvals_2022_2026_routers` | USDC, USDT and DAI approvals to the Uniswap and Sushi spenders, with flags for unlimited, zero amount, contract and bot. |
| `06_…`, `08_routers_tx….sql` | `…_routers_tx` | Sender and recipient of each approval's transaction, to tell a direct `approve()` call from a permit used inside a router call. |
| `09_unified_series.sql` | `approvals_routers_2020_2026` | One table for the whole period with `path` and `how`. |
| `10_unified_rolling_windows.sql` | query result | Trailing 1, 3 and 6 month windows per path. |
| `11_all_tokens_routers.sql` | `approvals_routers_all_tokens_2020_2026` | The same table for every token, with a token class. Scans about 532 GB. |
| `12_token_split_windows.sql` | query result | Rolling windows split by approved token. |
| `13_within_wallet_stability.sql` | query result | Follows each wallet from one 1, 3 or 6 month block to its next active block and counts whether its approval type stayed the same. |
| `14_windows_by_contract.sql` | `rolling_windows_by_contract` | Trailing 1, 3 and 6 month windows per contract group: V2 routers, V3 routers, Universal Routers, Permit2, SushiSwap. |
| `15_subset_summary.sql` | query result | Summary of the windows in `14` that lie inside each time subset: the V2, V3 and V4 periods, and before and after EIP-1559. |
| `16_v1_fetch.sql` | `logs_2018_2020_v1_fetch` | Approval events and Uniswap V1 factory events, 2018-11-01 to 2020-04-30. Scans about 168 GB. |
| `17_v1_approvals.sql` | `approvals_v1_2018_2026` | Approvals of a token to its own V1 exchange contract, with the same flags as `02`. Scans about 108 GB. |
| `18_v1_windows.sql` | query result | Trailing 1, 3 and 6 month windows for V1. Until May 2019 most V1 approvals were a fixed 100 million tokens, which the 2^255 rule counts as not unlimited. |
| `19_v1_amounts_by_period.sql` | query result | V1 wallets by approval amount before, during and after the mid-May 2019 change. |
| `20_permit2_monthly.sql` | query result | Monthly unlimited share of direct approvals to Permit2. |
| `03_rolling_windows.sql`, `04_period_splits.sql` | query result | The first 2020 to 2022 pass, before permits were separated. Kept for the record; `10` and `12` replace them. |

Notes:

- The raw fetches are the expensive step. BigQuery bills by date range and
  columns scanned, not by rows returned, so run `--dry_run` first and run each
  raw fetch once.
- `05` creates the table on its first date range. Load the second range with
  `INSERT INTO`, because `CREATE TABLE IF NOT EXISTS` does nothing once the
  table exists.
- Amounts are kept as the raw 32-byte hex word (`amount_hex`); BigQuery has no
  numeric type wide enough for a uint256.
- The source was checked against the Dune-sourced approvals for November and
  December 2022: 13,712 of 13,712 rows matched on transaction, token, wallet,
  spender and amount.
- The exported results are in `datasets/analysis/historical_*.csv`.

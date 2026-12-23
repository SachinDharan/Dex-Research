# Rolling three-month approval choices

[Download all counts and percentages](../datasets/analysis/rolling_quadrants.csv).
Filter both first-approval columns to blanks for the overall results.
Each row below counts wallets with eligible grants on both paths within the
same three calendar months. U means at least one unlimited grant (≥ 2²⁵⁵).
E means only smaller positive grants, which can exceed the actual trade size.

## Uniswap path (first letter) and SushiSwap (second letter)

| UTC months | Wallets | UU | EE | UE | EU |
|---|---:|---:|---:|---:|---:|
| Dec 2022–Feb 2023 | 12,150 | 95.71% | 1.11% | 1.79% | 1.38% |
| Apr–Jun 2023 | 3,832 | 36.72% | 40.63% | 19.39% | 3.26% |
| Dec 2025–Feb 2026 | 2,499 | 21.13% | 18.97% | 59.50% | 0.40% |

The first two windows bracket the March 2023 decline.
Both the mix of grants and the number of qualifying wallets changed.
These are repeated samples. They cannot tell us how many individual wallets switched.

### First observed grant for wallets in December 2025–February 2026

| First platform | First type | Wallets | UU | EE | UE | EU |
|---|---|---:|---:|---:|---:|---:|
| Uniswap path | U | 1,492 | 471 | 130 | 888 | 3 |
| Uniswap path | E | 453 | 20 | 232 | 198 | 3 |
| SushiSwap | U | 93 | 20 | 34 | 38 | 1 |
| SushiSwap | E | 366 | 17 | 59 | 288 | 2 |
| Aave or Compound | Either | 95 | 0 | 19 | 75 | 1 |
| **All** | | **2,499** | **528** | **474** | **1,487** | **10** |

The CSV separates each lending platform and first type. First means the earliest
eligible log across all four platforms from May 2020 onward, ordered by block
time and log index, with transaction hash as a tie-breaker. It can predate
the window or occur inside it. In the latter case it contributes to the
outcome, so these comparisons do not independently measure persistence.

## Scope and interpretation

- Use the CSV's platform A then B for letter order. Each wallet counts once
  per pair per window, across tokens. Overlapping windows and pairs share
  wallets. Only nonempty pairs and first-grant groups appear. Window dates
  label the first and last included months by their first day.
- The common router and lending history runs May 2020–February 2026.
  SushiSwap first appears in September 2020. V1 exchange approvals are
  outside this router sample. Direct wallet-to-token transactions only,
  excluding zero grants, contract wallets and protocol-specific bot flags.
  Unlike the [four-month study](cross_protocol_defaults.md), this sample
  requires no qualifying swap and includes all tokens.
- The Uniswap path includes shared Permit2. Spenders alone cannot establish
  which interface or default a wallet saw. UE means unlimited on A and
  limited on B. Interpreting UE as default-following requires independent
  evidence of those defaults for that period.

## Reproduction

From approval-study with BigQuery access to the outputs of queries 11 and 26,
run the following. Query 32 creates a logical view with wallet, protocol,
block number and time, transaction hash, log index, token, spender, raw
amount and type. All 36,189,409 qualifying logs matched a block in this run.

```sh
q=queries/historical_2020_2022
bq --project_id=dex-research query --use_legacy_sql=false < "$q/32_approval_events.sql"
bq --project_id=dex-research --quiet --format=csv query --use_legacy_sql=false --max_rows=5000 < "$q/33_rolling_quadrants.sql" > datasets/analysis/rolling_quadrants.csv
python3 "$q/check_quadrants.py"
```

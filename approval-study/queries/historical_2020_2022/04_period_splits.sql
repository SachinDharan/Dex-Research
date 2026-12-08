/* Wallet-level comparison across the protocol periods from the 2026 meeting:
   before the Uniswap V3 launch (2021-05-05), V3 before EIP-1559, and after
   EIP-1559 (2021-08-05). pct_mixed = wallets with both an unlimited and an
   exact grant in the period, among wallets with two or more grants. */
WITH g AS (
  SELECT side, router, wallet, is_unlimited,
    CASE WHEN DATE(block_time) < '2021-05-05' THEN '1 pre-V3 (to 2021-05-04)'
         WHEN DATE(block_time) < '2021-08-05' THEN '2 V3, pre-EIP-1559'
         ELSE '3 post-EIP-1559 (from 2021-08-05)' END AS period
  FROM `dex-research.reference.approvals_2020_2022_routers`
  WHERE NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma),
scopes AS (
  SELECT side AS scope, period, wallet, is_unlimited FROM g
  UNION ALL SELECT router, period, wallet, is_unlimited FROM g WHERE side = 'uniswap'),
w AS (
  SELECT scope, period, wallet, COUNT(*) AS n, LOGICAL_OR(is_unlimited) AS any_u, LOGICAL_OR(NOT is_unlimited) AS any_e
  FROM scopes GROUP BY 1, 2, 3)
SELECT scope, period, COUNT(*) AS wallets,
  ROUND(100 * COUNTIF(any_u) / COUNT(*), 1) AS pct_any_unlimited,
  ROUND(100 * COUNTIF(NOT any_e) / COUNT(*), 1) AS pct_only_unlimited,
  COUNTIF(n >= 2) AS wallets_2plus,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(n >= 2 AND any_u AND any_e), COUNTIF(n >= 2)), 1) AS pct_mixed
FROM w GROUP BY 1, 2 ORDER BY 1, 2;

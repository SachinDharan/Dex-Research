/* Summary of the windows in 14 that lie entirely inside each time subset.
   The month of each event is left out of both sides:
   V3 launch 2021-05-05, EIP-1559 2021-08-05, V4 launch 2025-01-31.
   Windows with fewer than 500 wallets are dropped. */
WITH subsets AS (
  SELECT * FROM UNNEST([
    STRUCT('1 pre_eip1559' AS subset, DATE '2020-05-01' AS s, DATE '2021-07-01' AS e),
    ('2 post_eip1559', DATE '2021-09-01', DATE '2026-02-01'),
    ('3 v2_era', DATE '2020-05-01', DATE '2021-04-01'),
    ('4 v3_era', DATE '2021-06-01', DATE '2024-12-01'),
    ('5 v4_era', DATE '2025-02-01', DATE '2026-02-01'),
    ('6 v3_era_pre_eip1559', DATE '2021-06-01', DATE '2021-07-01'),
    ('7 post_eip1559_to_2023_02', DATE '2021-09-01', DATE '2023-02-01')])),
/* Wallet-weighted share needs non-overlapping windows, so it uses 1-month rows only. */
pooled AS (
  SELECT subset, contract_group,
    ROUND(100 * SUM(wallets_unlimited) / SUM(wallets), 1) AS pct_unlimited_wallet_months
  FROM `dex-research.reference.rolling_windows_by_contract` w JOIN subsets ON w.window_start >= s AND w.window_end <= e
  WHERE window_months = 1 GROUP BY 1, 2)
SELECT subset, w.contract_group, window_months, COUNT(*) AS windows,
  ROUND(AVG(wallets)) AS avg_wallets,
  ROUND(AVG(pct_unlimited), 1) AS mean_pct_unlimited,
  MIN(pct_unlimited) AS min_pct, MAX(pct_unlimited) AS max_pct,
  ANY_VALUE(pct_unlimited_wallet_months) AS pct_unlimited_wallet_months
FROM `dex-research.reference.rolling_windows_by_contract` w
JOIN subsets ON w.window_start >= s AND w.window_end <= e
JOIN pooled p USING (subset, contract_group)
WHERE wallets >= 500
GROUP BY 1, 2, 3 ORDER BY 1, 2, 3;

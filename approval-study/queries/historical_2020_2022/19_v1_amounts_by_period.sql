/* Uniswap V1 wallets by approval amount, in three periods around the
   mid-May 2019 change. fixed_100m = exactly 1e26 raw units (100 million
   tokens at 18 decimals), the most common amount before the change. */
WITH w AS (
  SELECT CASE WHEN DATE(block_time) < '2019-05-05' THEN '1 2018-11-02 to 2019-05-04'
              WHEN DATE(block_time) < '2019-05-19' THEN '2 2019-05-05 to 2019-05-18'
              ELSE '3 2019-05-19 to 2020-04-30' END AS period, wallet,
    LOGICAL_OR(amount_hex = '0x00000000000000000000000000000000000000000052b7d2dcc80cd2e4000000') AS fixed_100m,
    LOGICAL_OR(is_unlimited) AS u
  FROM `dex-research.reference.approvals_v1_2018_2026`
  WHERE DATE(block_time) <= '2020-04-30' AND NOT is_contract AND NOT is_zero AND NOT is_bot_3sigma
  GROUP BY 1, 2)
SELECT period, COUNT(*) AS wallets,
  ROUND(100 * COUNTIF(fixed_100m) / COUNT(*), 1) AS pct_fixed_100m,
  ROUND(100 * COUNTIF(u) / COUNT(*), 1) AS pct_unlimited,
  ROUND(100 * COUNTIF(fixed_100m OR u) / COUNT(*), 1) AS pct_either
FROM w GROUP BY 1 ORDER BY 1;

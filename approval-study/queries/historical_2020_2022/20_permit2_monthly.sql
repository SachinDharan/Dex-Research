/* Monthly share of wallets whose direct approvals to Permit2 include an
   unlimited one, any token, contracts and bots removed. */
WITH w AS (
  SELECT DATE_TRUNC(DATE(block_time), MONTH) AS month, wallet, LOGICAL_OR(is_unlimited) AS u
  FROM `dex-research.reference.approvals_routers_all_tokens_2020_2026`
  WHERE how = 'direct' AND spender = '0x000000000022d473030f116ddee9f6b43ac78ba3'
    AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma AND DATE(block_time) >= '2022-12-01'
  GROUP BY 1, 2)
SELECT month, COUNT(*) AS wallets, ROUND(100 * COUNTIF(u) / COUNT(*), 1) AS pct_unlimited
FROM w GROUP BY 1 ORDER BY 1;

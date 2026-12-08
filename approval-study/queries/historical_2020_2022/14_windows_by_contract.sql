/* Trailing 1, 3 and 6 month windows per contract group, 2020-05..2026-02.
   Direct non-zero approvals of any token; contracts and bots removed.
   contract_group: uniswap_v2_router (Router01, Router02), uniswap_v3_router (SwapRouter,
   SwapRouter02; SwapRouter02 also routes V2 pools), uniswap_universal_router,
   uniswap_permit2, sushi. pct_unlimited = share of wallets in the window with any
   unlimited approval to that group. */
CREATE OR REPLACE TABLE `dex-research.reference.rolling_windows_by_contract` AS
WITH wm AS (
  SELECT CASE
      WHEN path = 'sushi' THEN 'sushi'
      WHEN spender IN ('0x7a250d5630b4cf539739df2c5dacb4c659f2488d', '0xf164fc0ec4e93095b804a4795bbe1e041497b92a') THEN 'uniswap_v2_router'
      WHEN spender IN ('0xe592427a0aece92de3edee1f18e0157c05861564', '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45') THEN 'uniswap_v3_router'
      WHEN spender = '0x000000000022d473030f116ddee9f6b43ac78ba3' THEN 'uniswap_permit2'
      ELSE 'uniswap_universal_router' END AS contract_group,
    DATE_TRUNC(DATE(block_time), MONTH) AS m, wallet, LOGICAL_OR(is_unlimited) AS u
  FROM `dex-research.reference.approvals_routers_all_tokens_2020_2026`
  WHERE how = 'direct' AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
  GROUP BY 1, 2, 3),
ends AS (SELECT DISTINCT contract_group, m AS window_end FROM wm)
SELECT e.contract_group, k AS window_months,
  DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) AS window_start, e.window_end,
  COUNT(DISTINCT wm.wallet) AS wallets,
  COUNT(DISTINCT IF(wm.u, wm.wallet, NULL)) AS wallets_unlimited,
  ROUND(100 * COUNT(DISTINCT IF(wm.u, wm.wallet, NULL)) / COUNT(DISTINCT wm.wallet), 1) AS pct_unlimited
FROM ends e CROSS JOIN UNNEST([1, 3, 6]) AS k
JOIN wm ON wm.contract_group = e.contract_group
  AND wm.m BETWEEN DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) AND e.window_end
WHERE DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) >= DATE '2020-05-01'
GROUP BY 1, 2, 3, 4;

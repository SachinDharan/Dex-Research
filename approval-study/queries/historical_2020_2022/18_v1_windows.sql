/* Trailing 1, 3 and 6 month windows for Uniswap V1, same definition as 14:
   share of wallets with any unlimited non-zero approval in the window,
   contracts and bots removed. V1 has no permits, so every approval counts. */
WITH wm AS (
  SELECT DATE_TRUNC(DATE(block_time), MONTH) AS m, wallet, LOGICAL_OR(is_unlimited) AS u
  FROM `dex-research.reference.approvals_v1_2018_2026`
  WHERE NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
  GROUP BY 1, 2),
ends AS (SELECT DISTINCT m AS window_end FROM wm)
SELECT 'uniswap_v1_exchange' AS contract_group, k AS window_months,
  DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) AS window_start, e.window_end,
  COUNT(DISTINCT wm.wallet) AS wallets,
  COUNT(DISTINCT IF(wm.u, wm.wallet, NULL)) AS wallets_unlimited,
  ROUND(100 * COUNT(DISTINCT IF(wm.u, wm.wallet, NULL)) / COUNT(DISTINCT wm.wallet), 1) AS pct_unlimited
FROM ends e CROSS JOIN UNNEST([1, 3, 6]) AS k
JOIN wm ON wm.m BETWEEN DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) AND e.window_end
WHERE DATE_SUB(e.window_end, INTERVAL k - 1 MONTH) >= DATE '2018-11-01'
GROUP BY 1, 2, 3, 4 ORDER BY 2, 4;

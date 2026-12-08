/* Split by approved token: share of wallets whose direct approvals of a token
   class include an unlimited one, in trailing 1, 3 and 6 month windows. */
WITH wm AS (
  SELECT path, token_class, DATE_TRUNC(DATE(block_time), MONTH) AS m, wallet, LOGICAL_OR(is_unlimited) AS u
  FROM `dex-research.reference.approvals_routers_all_tokens_2020_2026`
  WHERE how = 'direct' AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
  GROUP BY 1, 2, 3, 4),
ends AS (SELECT DISTINCT path, token_class, m AS window_end FROM wm),
k AS (SELECT k FROM UNNEST([1, 3, 6]) AS k)
SELECT e.path, e.token_class, e.window_end, k.k AS window_months,
  COUNT(DISTINCT wm.wallet) AS wallets,
  ROUND(100 * COUNT(DISTINCT IF(wm.u, wm.wallet, NULL)) / COUNT(DISTINCT wm.wallet), 1) AS pct_unlimited
FROM ends e CROSS JOIN k
JOIN wm ON wm.path = e.path AND wm.token_class = e.token_class
  AND wm.m BETWEEN DATE_SUB(e.window_end, INTERVAL k.k - 1 MONTH) AND e.window_end
GROUP BY 1, 2, 3, 4 ORDER BY 1, 2, 4, 3;

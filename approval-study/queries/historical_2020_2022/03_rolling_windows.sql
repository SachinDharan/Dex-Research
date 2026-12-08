/* Wallet-weighted unlimited share in trailing 1, 3 and 6 month windows.
   A wallet counts once per window and is unlimited if any non-zero grant in
   the window is unlimited. Contracts and 3-sigma bots are excluded. */
WITH wm AS (
  SELECT side, DATE_TRUNC(DATE(block_time), MONTH) AS m, wallet, LOGICAL_OR(is_unlimited) AS any_u
  FROM `dex-research.reference.approvals_2020_2022_routers`
  WHERE NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
  GROUP BY 1, 2, 3),
ends AS (SELECT DISTINCT side, m AS window_end FROM wm),
k AS (SELECT k FROM UNNEST([1, 3, 6]) AS k)
SELECT e.side, e.window_end, k.k AS window_months,
  COUNT(DISTINCT wm.wallet) AS wallets,
  ROUND(100 * COUNT(DISTINCT IF(wm.any_u, wm.wallet, NULL)) / COUNT(DISTINCT wm.wallet), 1) AS pct_unlimited
FROM ends e CROSS JOIN k
JOIN wm ON wm.side = e.side AND wm.m BETWEEN DATE_SUB(e.window_end, INTERVAL k.k - 1 MONTH) AND e.window_end
GROUP BY 1, 2, 3
ORDER BY 1, 3, 2;

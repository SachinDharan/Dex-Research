/* Trailing 1, 3 and 6 month windows over 2020-05..2026-02, per path
   (uniswap = routers + Permit2, sushi = all Sushi routers).
   pct_unlimited_direct: of wallets with a direct non-zero approval in the
   window, the share with any unlimited one.
   pct_wallets_permit: of all wallets in the window, the share with an
   approval made inside a call to the spender. */
WITH wm AS (
  SELECT path, DATE_TRUNC(DATE(block_time), MONTH) AS m, wallet,
    LOGICAL_OR(how = 'direct') AS d, LOGICAL_OR(how = 'direct' AND is_unlimited) AS du,
    LOGICAL_OR(how = 'in_spender') AS p
  FROM `dex-research.reference.approvals_routers_2020_2026`
  WHERE NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma AND how != 'other'
  GROUP BY 1, 2, 3),
ends AS (SELECT DISTINCT path, m AS window_end FROM wm),
k AS (SELECT k FROM UNNEST([1, 3, 6]) AS k)
SELECT e.path, e.window_end, k.k AS window_months,
  COUNT(DISTINCT wm.wallet) AS wallets,
  COUNT(DISTINCT IF(wm.d, wm.wallet, NULL)) AS wallets_direct,
  ROUND(100 * SAFE_DIVIDE(COUNT(DISTINCT IF(wm.du, wm.wallet, NULL)), COUNT(DISTINCT IF(wm.d, wm.wallet, NULL))), 1) AS pct_unlimited_direct,
  ROUND(100 * COUNT(DISTINCT IF(wm.p, wm.wallet, NULL)) / COUNT(DISTINCT wm.wallet), 1) AS pct_wallets_permit
FROM ends e CROSS JOIN k
JOIN wm ON wm.path = e.path AND wm.m BETWEEN DATE_SUB(e.window_end, INTERVAL k.k - 1 MONTH) AND e.window_end
GROUP BY 1, 2, 3 ORDER BY 1, 3, 2;

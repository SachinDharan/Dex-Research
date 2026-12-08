/* Within-wallet stability: does the same wallet keep the same kind of approval
   from one window to the next? Direct approvals only, contracts and bots removed.
   Windows are fixed calendar blocks of 1, 3 or 6 months counted from 2020-05.
   A window's state is U (every approval unlimited), E (every approval exact)
   or M (both). unit = 'wallet' pools all tokens; unit = 'wallet_token' holds
   the token fixed (USDC, USDT, DAI, WETH only).
   era: 'pre' = both windows end before March 2023, 'post' = both start after
   it, 'across' = anything else. March 2023 is month index 34. */
WITH base AS (
  SELECT path, wallet, token, token_class, is_unlimited,
    DATE_DIFF(DATE_TRUNC(DATE(block_time), MONTH), DATE '2020-05-01', MONTH) AS mi
  FROM `dex-research.reference.approvals_routers_all_tokens_2020_2026`
  WHERE how = 'direct' AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma),
g AS (
  SELECT 'wallet' AS unit, path, wallet AS id, is_unlimited, mi FROM base
  UNION ALL
  SELECT 'wallet_token', path, CONCAT(wallet, '|', token), is_unlimited, mi FROM base
  WHERE token_class IN ('USDC', 'USDT', 'DAI', 'WETH')),
w AS (
  SELECT unit, k, path, id, DIV(mi, k) AS win,
    CASE WHEN LOGICAL_AND(is_unlimited) THEN 'U' WHEN LOGICAL_OR(is_unlimited) THEN 'M' ELSE 'E' END AS state
  FROM g CROSS JOIN UNNEST([1, 3, 6]) AS k
  GROUP BY 1, 2, 3, 4, 5),
t AS (
  SELECT *, LAG(state) OVER p AS prev_state, LAG(win) OVER p AS prev_win
  FROM w WINDOW p AS (PARTITION BY unit, k, path, id ORDER BY win)),
tr AS (
  SELECT unit, k, path,
    CASE WHEN win * k + k - 1 < 34 THEN 'pre' WHEN prev_win * k > 34 THEN 'post' ELSE 'across' END AS era,
    prev_state, state
  FROM t WHERE prev_state IS NOT NULL)
SELECT unit, k AS window_months, path, era, prev_state, state AS next_state, COUNT(*) AS transitions
FROM tr GROUP BY 1, 2, 3, 4, 5, 6
ORDER BY 1, 2, 3, 4, 5, 6;

/* One approval table for 2020-05..2026-02 with the way each approval happened:
   'direct'    tx sent by the wallet to the token (a plain approve() call)
   'in_spender' Approval emitted inside a call to the spender (signed permit)
   'other'     emitted inside a call to some other contract. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_routers_2020_2026`
PARTITION BY DATE(block_time) CLUSTER BY path, wallet AS
WITH u AS (
  SELECT block_time, tx_hash, log_index, token, token_symbol, wallet, spender, router, side,
         is_zero, is_unlimited, is_contract, is_bot_3sigma
  FROM `dex-research.reference.approvals_2020_2022_routers`
  UNION ALL
  SELECT block_time, tx_hash, log_index, token, token_symbol, wallet, spender, router, side,
         is_zero, is_unlimited, is_contract, is_bot_3sigma
  FROM `dex-research.reference.approvals_2022_2026_routers`),
x AS (SELECT * FROM `dex-research.reference.approvals_2020_2022_routers_tx`
      UNION ALL SELECT * FROM `dex-research.reference.approvals_2022_2026_routers_tx`)
SELECT u.*, IF(u.side = 'sushi', 'sushi', 'uniswap') AS path,
  CASE WHEN x.tx_to = u.token AND x.tx_from = u.wallet THEN 'direct'
       WHEN x.tx_to = u.spender THEN 'in_spender' ELSE 'other' END AS how
FROM u LEFT JOIN x USING (tx_hash);

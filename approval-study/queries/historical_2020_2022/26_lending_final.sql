/* Final lending table: the base table from 24 with the way each approval happened
   (same three values as 09 and 11) and the 3 sigma count flag, computed per protocol
   over direct approvals of non-contract wallets. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_lending_2020_2026`
PARTITION BY DATE(block_time) CLUSTER BY contract_group, wallet AS
WITH f AS (
  SELECT b.*,
    CASE WHEN x.tx_to = b.token AND x.tx_from = b.wallet THEN 'direct'
         WHEN x.tx_to = b.spender THEN 'in_spender' ELSE 'other' END AS how
  FROM `dex-research.reference.approvals_lending_base_2020_2026` b
  LEFT JOIN `dex-research.reference.approvals_lending_tx` x USING (tx_hash)),
cnt AS (SELECT protocol, wallet, COUNT(*) n FROM f WHERE how = 'direct' AND NOT is_contract GROUP BY 1, 2),
cut AS (SELECT protocol, AVG(n) + 3 * STDDEV_POP(n) AS cutoff FROM cnt GROUP BY 1)
SELECT f.*, IFNULL(cnt.n > cut.cutoff, FALSE) AS is_bot_3sigma
FROM f LEFT JOIN cnt USING (protocol, wallet) LEFT JOIN cut USING (protocol);

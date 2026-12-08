/* Transaction sender and recipient for each approval in
   approvals_2022_2026_routers, same purpose as 06_routers_tx.sql.
   Scans about 251 GB. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_2022_2026_routers_tx` AS
SELECT t.`hash` AS tx_hash, t.from_address AS tx_from, t.to_address AS tx_to
FROM `bigquery-public-data.crypto_ethereum.transactions` t
WHERE DATE(t.block_timestamp) BETWEEN '2022-11-01' AND '2026-02-28'
  AND t.`hash` IN (SELECT DISTINCT tx_hash FROM `dex-research.reference.approvals_2022_2026_routers`);

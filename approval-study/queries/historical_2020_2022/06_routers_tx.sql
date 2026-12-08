/* Transaction sender and recipient for each router approval in
   approvals_2020_2022_routers. tx_to = token means a direct approve() call;
   tx_to = router means the Approval was emitted inside a router call, which
   is how an EIP-2612 permit signature is spent. Scans about 175 GB. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_2020_2022_routers_tx` AS
SELECT t.`hash` AS tx_hash, t.from_address AS tx_from, t.to_address AS tx_to
FROM `bigquery-public-data.crypto_ethereum.transactions` t
WHERE DATE(t.block_timestamp) BETWEEN '2020-05-01' AND '2022-10-31'
  AND t.`hash` IN (SELECT DISTINCT tx_hash FROM `dex-research.reference.approvals_2020_2022_routers`);

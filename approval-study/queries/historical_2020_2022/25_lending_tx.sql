/* Transaction sender and recipient for each approval in approvals_lending_base_2020_2026,
   to tell a direct approve() call from a permit used inside a protocol call.
   Scans about 427 GB of the public transactions table.
   As run on 2026-12-17 it was loaded in two parts: 2023-02-01 to 2023-04-30 first
   (CREATE TABLE), then the remaining dates (INSERT INTO). The result is the same.
   All 2,152,860 distinct transactions in the base table were matched. */
CREATE TABLE `dex-research.reference.approvals_lending_tx` AS
SELECT DATE(t.block_timestamp) AS day, t.`hash` AS tx_hash, t.from_address AS tx_from, t.to_address AS tx_to
FROM `bigquery-public-data.crypto_ethereum.transactions` t
WHERE DATE(t.block_timestamp) BETWEEN '2020-05-01' AND '2026-02-28'
  AND t.`hash` IN (SELECT DISTINCT tx_hash FROM `dex-research.reference.approvals_lending_base_2020_2026`);

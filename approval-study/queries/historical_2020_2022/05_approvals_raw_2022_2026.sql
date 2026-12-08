/* Extension of 01_approvals_raw.sql past 2022-10-31, same source and schema.
   Loaded in two date ranges because the full range scans about 1.85 TB:
   2022-11-01..2024-12-31 (966 GB) and 2025-01-01..2026-02-28 (883 GB).
   Set @start_date/@end_date per run; the second run uses INSERT INTO. */
CREATE TABLE IF NOT EXISTS `dex-research.reference.approvals_2022_2026_raw`
PARTITION BY DATE(block_time) CLUSTER BY spender, wallet AS
SELECT block_timestamp AS block_time, block_number, transaction_hash AS tx_hash, log_index,
  address AS token,
  CONCAT('0x', SUBSTR(topics[OFFSET(1)], 27)) AS wallet,
  CONCAT('0x', SUBSTR(topics[OFFSET(2)], 27)) AS spender,
  data AS amount_hex
FROM `bigquery-public-data.crypto_ethereum.logs`
WHERE DATE(block_timestamp) BETWEEN @start_date AND @end_date
  AND ARRAY_LENGTH(topics) = 3
  AND topics[OFFSET(0)] = '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925';

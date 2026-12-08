/* ERC-20 Approval events, 2020-05-01 to 2022-10-31, from Google's public
   Ethereum dataset. Store-broad: every token, wallet and spender.
   ARRAY_LENGTH(topics) = 3 drops ERC-721 Approval, which shares the signature
   but indexes tokenId. Scans about 768 GB; run once. */
CREATE TABLE `dex-research.reference.approvals_2020_2022_raw`
PARTITION BY DATE(block_time) CLUSTER BY spender, wallet AS
SELECT block_timestamp AS block_time, block_number, transaction_hash AS tx_hash, log_index,
  address AS token,
  CONCAT('0x', SUBSTR(topics[OFFSET(1)], 27)) AS wallet,
  CONCAT('0x', SUBSTR(topics[OFFSET(2)], 27)) AS spender,
  data AS amount_hex
FROM `bigquery-public-data.crypto_ethereum.logs`
WHERE DATE(block_timestamp) BETWEEN '2020-05-01' AND '2022-10-31'
  AND ARRAY_LENGTH(topics) = 3
  AND topics[OFFSET(0)] = '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925';

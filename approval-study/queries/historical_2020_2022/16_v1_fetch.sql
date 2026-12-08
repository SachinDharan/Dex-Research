/* Logs from 2018-11-01 (V1 launch month) to 2020-04-30 in one scan:
   every ERC-20 Approval event, plus every event of the Uniswap V1 factory
   (NewExchange lists the exchange contract for each token).
   Scans about 168 GB; run once. */
CREATE TABLE `dex-research.reference.logs_2018_2020_v1_fetch`
PARTITION BY DATE(block_time) CLUSTER BY address AS
SELECT block_timestamp AS block_time, block_number, transaction_hash AS tx_hash, log_index,
  address, topics, data
FROM `bigquery-public-data.crypto_ethereum.logs`
WHERE DATE(block_timestamp) BETWEEN '2018-11-01' AND '2020-04-30'
  AND ((ARRAY_LENGTH(topics) = 3
        AND topics[OFFSET(0)] = '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925')
       OR address = '0xc0a47dfe034b400b47bdad5fecda2621de6c4d95');

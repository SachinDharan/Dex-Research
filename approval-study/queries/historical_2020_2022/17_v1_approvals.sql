/* Approvals of a token to that token's own Uniswap V1 exchange,
   2018-11 to 2026-02. V1 has no router: each token has one exchange
   contract and the wallet approves that contract. Exchanges come from the
   factory's NewExchange(token, exchange) events up to 2020-04-30.
   Flags follow 02: is_unlimited = amount >= 2^255; is_bot_3sigma = approval
   count above mean + 3 SD over non-contract wallets. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_v1_2018_2026`
PARTITION BY DATE(block_time) CLUSTER BY wallet AS
WITH ex AS (
  SELECT CONCAT('0x', SUBSTR(topics[OFFSET(1)], 27)) AS token,
         CONCAT('0x', SUBSTR(topics[OFFSET(2)], 27)) AS exchange
  FROM `dex-research.reference.logs_2018_2020_v1_fetch`
  WHERE address = '0xc0a47dfe034b400b47bdad5fecda2621de6c4d95'
    AND topics[OFFSET(0)] = '0x9d42cb017eb05bd8944ab536a8b35bc68085931dd5f4356489801453923953f9'),
a AS (
  SELECT block_time, tx_hash, log_index, address AS token,
    CONCAT('0x', SUBSTR(topics[OFFSET(1)], 27)) AS wallet,
    CONCAT('0x', SUBSTR(topics[OFFSET(2)], 27)) AS spender, data AS amount_hex
  FROM `dex-research.reference.logs_2018_2020_v1_fetch`
  WHERE address != '0xc0a47dfe034b400b47bdad5fecda2621de6c4d95'
  UNION ALL
  SELECT block_time, tx_hash, log_index, token, wallet, spender, amount_hex
  FROM `dex-research.reference.approvals_2020_2022_raw`
  UNION ALL
  SELECT block_time, tx_hash, log_index, token, wallet, spender, amount_hex
  FROM `dex-research.reference.approvals_2022_2026_raw`),
f AS (
  SELECT a.*,
    amount_hex = '0x0000000000000000000000000000000000000000000000000000000000000000' AS is_zero,
    SUBSTR(amount_hex, 3, 1) IN ('8','9','a','b','c','d','e','f') AS is_unlimited,
    c.address IS NOT NULL AS is_contract
  FROM a JOIN ex ON ex.exchange = a.spender AND ex.token = a.token
  LEFT JOIN (SELECT DISTINCT address FROM `bigquery-public-data.crypto_ethereum.contracts`) c
    ON c.address = a.wallet
  WHERE LENGTH(a.amount_hex) = 66),
cnt AS (SELECT wallet, COUNT(*) n FROM f WHERE NOT is_contract GROUP BY 1),
cut AS (SELECT AVG(n) + 3 * STDDEV_POP(n) AS cutoff FROM cnt)
SELECT f.*, IFNULL(cnt.n > cut.cutoff, FALSE) AS is_bot_3sigma
FROM f LEFT JOIN cnt USING (wallet) CROSS JOIN cut;

/* Every token's approvals to the Uniswap-path and Sushi-path spenders,
   2020-05..2026-02, for the split by approved token. Same flags as the
   stablecoin working tables. The transaction join matters more here: many
   tokens emit Approval on every transferFrom, and only how = 'direct'
   (wallet called approve() on the token) is a choice of amount.
   Scans about 426 GB of the public transactions table. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_routers_all_tokens_2020_2026`
PARTITION BY DATE(block_time) CLUSTER BY path, token_class, wallet AS
WITH raw AS (
  SELECT * FROM `dex-research.reference.approvals_2020_2022_raw`
  UNION ALL SELECT * FROM `dex-research.reference.approvals_2022_2026_raw`),
r AS (
  SELECT block_time, tx_hash, log_index, token, wallet, spender, amount_hex,
    IF(spender IN ('0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f','0xac4c6e212a361c968f1725b4d055b47e63f80b75',
                   '0xe43ca1dee3f0fc1e2df73a0745674545f11a59f5','0xd2b37ade14708bf18904047b1e31f8166d39612b'),
       'sushi', 'uniswap') AS path,
    CASE token
      WHEN '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48' THEN 'USDC'
      WHEN '0xdac17f958d2ee523a2206206994597c13d831ec7' THEN 'USDT'
      WHEN '0x6b175474e89094c44da98b954eedeac495271d0f' THEN 'DAI'
      WHEN '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2' THEN 'WETH'
      ELSE 'other' END AS token_class
  FROM raw
  WHERE spender IN ('0x000000000022d473030f116ddee9f6b43ac78ba3','0x66a9893cc07d91d95644aedd05d03f95e1dba8af',
                    '0x3fc91a3afd70395cd496c647d5a6cc9d4b2b7fad','0xef1c6e67703c7bd7107eed8303fbe6ec2554bf6b',
                    '0x7a250d5630b4cf539739df2c5dacb4c659f2488d','0xf164fc0ec4e93095b804a4795bbe1e041497b92a',
                    '0xe592427a0aece92de3edee1f18e0157c05861564','0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45',
                    '0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f','0xac4c6e212a361c968f1725b4d055b47e63f80b75',
                    '0xe43ca1dee3f0fc1e2df73a0745674545f11a59f5','0xd2b37ade14708bf18904047b1e31f8166d39612b')
    AND LENGTH(amount_hex) = 66),
x AS (
  SELECT t.`hash` AS tx_hash, t.from_address AS tx_from, t.to_address AS tx_to
  FROM `bigquery-public-data.crypto_ethereum.transactions` t
  WHERE DATE(t.block_timestamp) BETWEEN '2020-05-01' AND '2026-02-28'
    AND t.`hash` IN (SELECT DISTINCT tx_hash FROM r)),
f AS (
  SELECT r.*,
    amount_hex = '0x0000000000000000000000000000000000000000000000000000000000000000' AS is_zero,
    SUBSTR(amount_hex, 3, 1) IN ('8','9','a','b','c','d','e','f') AS is_unlimited,
    c.address IS NOT NULL AS is_contract,
    CASE WHEN x.tx_to = r.token AND x.tx_from = r.wallet THEN 'direct'
         WHEN x.tx_to = r.spender THEN 'in_spender' ELSE 'other' END AS how
  FROM r LEFT JOIN x USING (tx_hash)
  LEFT JOIN (SELECT DISTINCT address FROM `bigquery-public-data.crypto_ethereum.contracts`) c ON c.address = r.wallet),
cnt AS (SELECT path, wallet, COUNT(*) n FROM f WHERE how = 'direct' AND NOT is_contract GROUP BY 1, 2),
cut AS (SELECT path, AVG(n) + 3 * STDDEV_POP(n) AS cutoff FROM cnt GROUP BY 1)
SELECT f.*, IFNULL(cnt.n > cut.cutoff, FALSE) AS is_bot_3sigma
FROM f LEFT JOIN cnt USING (path, wallet) LEFT JOIN cut USING (path);

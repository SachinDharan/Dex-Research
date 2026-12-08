/* Same working table as 02_approvals_routers.sql for 2022-11-01..2026-02-28.
   The spender set adds Permit2, the Universal Routers and the later Sushi
   routers (UNI_PATH_SPENDERS and SUSHI_ROUTERS in dexresearch/process).
   An approval to Permit2 is the ERC-20 layer only; the Permit2 sub-allowance
   is a second layer and is not in this table. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_2022_2026_routers`
PARTITION BY DATE(block_time) CLUSTER BY side, wallet AS
WITH r AS (
  SELECT a.*,
    CASE a.spender
      WHEN '0x000000000022d473030f116ddee9f6b43ac78ba3' THEN 'permit2'
      WHEN '0x66a9893cc07d91d95644aedd05d03f95e1dba8af' THEN 'uniswap_universal_router'
      WHEN '0x3fc91a3afd70395cd496c647d5a6cc9d4b2b7fad' THEN 'uniswap_universal_router'
      WHEN '0xef1c6e67703c7bd7107eed8303fbe6ec2554bf6b' THEN 'uniswap_universal_router'
      WHEN '0x7a250d5630b4cf539739df2c5dacb4c659f2488d' THEN 'uniswap_v2_router02'
      WHEN '0xe592427a0aece92de3edee1f18e0157c05861564' THEN 'uniswap_v3_swaprouter'
      WHEN '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45' THEN 'uniswap_swaprouter02'
      WHEN '0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f' THEN 'sushi_router02'
      WHEN '0xac4c6e212a361c968f1725b4d055b47e63f80b75' THEN 'sushi_redsnwapper'
      WHEN '0xe43ca1dee3f0fc1e2df73a0745674545f11a59f5' THEN 'sushi_routeprocessor'
      WHEN '0xd2b37ade14708bf18904047b1e31f8166d39612b' THEN 'sushi_routeprocessor' END AS router,
    CASE a.token
      WHEN '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48' THEN 'USDC'
      WHEN '0xdac17f958d2ee523a2206206994597c13d831ec7' THEN 'USDT'
      WHEN '0x6b175474e89094c44da98b954eedeac495271d0f' THEN 'DAI' END AS token_symbol
  FROM `dex-research.reference.approvals_2022_2026_raw` a
  WHERE a.spender IN ('0x000000000022d473030f116ddee9f6b43ac78ba3','0x66a9893cc07d91d95644aedd05d03f95e1dba8af',
                      '0x3fc91a3afd70395cd496c647d5a6cc9d4b2b7fad','0xef1c6e67703c7bd7107eed8303fbe6ec2554bf6b',
                      '0x7a250d5630b4cf539739df2c5dacb4c659f2488d','0xe592427a0aece92de3edee1f18e0157c05861564',
                      '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45','0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f',
                      '0xac4c6e212a361c968f1725b4d055b47e63f80b75','0xe43ca1dee3f0fc1e2df73a0745674545f11a59f5',
                      '0xd2b37ade14708bf18904047b1e31f8166d39612b')
    AND a.token IN ('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0xdac17f958d2ee523a2206206994597c13d831ec7',
                    '0x6b175474e89094c44da98b954eedeac495271d0f')
    AND LENGTH(a.amount_hex) = 66),
f AS (
  SELECT r.*, IF(router LIKE 'sushi%', 'sushi', IF(router = 'permit2', 'permit2', 'uniswap')) AS side,
    amount_hex = '0x0000000000000000000000000000000000000000000000000000000000000000' AS is_zero,
    SUBSTR(amount_hex, 3, 1) IN ('8','9','a','b','c','d','e','f') AS is_unlimited,
    c.address IS NOT NULL AS is_contract
  FROM r LEFT JOIN (SELECT DISTINCT address FROM `bigquery-public-data.crypto_ethereum.contracts`) c
    ON c.address = r.wallet),
cnt AS (SELECT side, wallet, COUNT(*) n FROM f WHERE NOT is_contract GROUP BY 1, 2),
cut AS (SELECT side, AVG(n) + 3 * STDDEV_POP(n) AS cutoff FROM cnt GROUP BY 1)
SELECT f.*, IFNULL(cnt.n > cut.cutoff, FALSE) AS is_bot_3sigma
FROM f LEFT JOIN cnt USING (side, wallet) LEFT JOIN cut USING (side);

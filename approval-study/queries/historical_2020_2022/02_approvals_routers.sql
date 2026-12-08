/* Working table: USDC/USDT/DAI approvals to the Uniswap and Sushi routers,
   with the flags the rolling-window queries need.
   is_unlimited: amount >= 2^255, i.e. the top hex digit is 8 or higher
   (same cutoff as NEAR_UNLIMITED in the per-arm analyses).
   is_contract: the approving address has deployed code.
   is_bot_3sigma: approval count above mean + 3 SD within the side, computed
   over non-contract wallets. This is only the count part of the per-arm bot
   rule; the behavioral part needs swaps, which this period does not have. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_2020_2022_routers`
PARTITION BY DATE(block_time) CLUSTER BY side, wallet AS
WITH r AS (
  SELECT a.*,
    CASE a.spender
      WHEN '0x7a250d5630b4cf539739df2c5dacb4c659f2488d' THEN 'uniswap_v2_router02'
      WHEN '0xf164fc0ec4e93095b804a4795bbe1e041497b92a' THEN 'uniswap_v2_router01'
      WHEN '0xe592427a0aece92de3edee1f18e0157c05861564' THEN 'uniswap_v3_swaprouter'
      WHEN '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45' THEN 'uniswap_swaprouter02'
      WHEN '0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f' THEN 'sushi_router02' END AS router,
    CASE a.token
      WHEN '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48' THEN 'USDC'
      WHEN '0xdac17f958d2ee523a2206206994597c13d831ec7' THEN 'USDT'
      WHEN '0x6b175474e89094c44da98b954eedeac495271d0f' THEN 'DAI' END AS token_symbol
  FROM `dex-research.reference.approvals_2020_2022_raw` a
  WHERE a.spender IN ('0x7a250d5630b4cf539739df2c5dacb4c659f2488d','0xf164fc0ec4e93095b804a4795bbe1e041497b92a',
                      '0xe592427a0aece92de3edee1f18e0157c05861564','0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45',
                      '0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f')
    AND a.token IN ('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0xdac17f958d2ee523a2206206994597c13d831ec7',
                    '0x6b175474e89094c44da98b954eedeac495271d0f')
    AND LENGTH(a.amount_hex) = 66),
f AS (
  SELECT r.*, IF(router = 'sushi_router02', 'sushi', 'uniswap') AS side,
    amount_hex = '0x0000000000000000000000000000000000000000000000000000000000000000' AS is_zero,
    SUBSTR(amount_hex, 3, 1) IN ('8','9','a','b','c','d','e','f') AS is_unlimited,
    c.address IS NOT NULL AS is_contract
  FROM r LEFT JOIN (SELECT DISTINCT address FROM `bigquery-public-data.crypto_ethereum.contracts`) c
    ON c.address = r.wallet),
cnt AS (SELECT side, wallet, COUNT(*) n FROM f WHERE NOT is_contract GROUP BY 1, 2),
cut AS (SELECT side, AVG(n) + 3 * STDDEV_POP(n) AS cutoff FROM cnt GROUP BY 1)
SELECT f.*, IFNULL(cnt.n > cut.cutoff, FALSE) AS is_bot_3sigma
FROM f LEFT JOIN cnt USING (side, wallet) LEFT JOIN cut USING (side);

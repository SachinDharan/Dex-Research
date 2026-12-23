/* Approvals of any token to the Aave and Compound contracts, 2020-05..2026-02,
   taken from the raw approval tables (no new scan of the public logs).
   contract_group:
     aave_v1_core       LendingPoolCore
     aave_v2_pool       LendingPool
     aave_v3_pool       the main V3 Pool (the Lido and EtherFi markets are not included)
     compound_v2_ctoken the 19 ERC-20 markets returned by Comptroller.getAllMarkets()
                        on 2026-12-17 (cETH takes no approval)
     compound_v3_comet  the USDC, USDT, WETH, wstETH and USDS Comets
   Compound V3 allow() is a separate all-or-nothing permission and is not here.
   Same is_zero, is_unlimited and is_contract rules as 11. The raw tables are
   clustered by spender, so this bills far less than their full size. */
CREATE OR REPLACE TABLE `dex-research.reference.approvals_lending_base_2020_2026`
PARTITION BY DATE(block_time) CLUSTER BY contract_group, wallet AS
WITH raw AS (
  SELECT * FROM `dex-research.reference.approvals_2020_2022_raw`
  UNION ALL SELECT * FROM `dex-research.reference.approvals_2022_2026_raw`),
r AS (
  SELECT block_time, tx_hash, log_index, token, wallet, spender, amount_hex,
    CASE
      WHEN spender = '0x3dfd23a6c5e8bbcfc9581d2e864a68feb6a076d3' THEN 'aave_v1_core'
      WHEN spender = '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9' THEN 'aave_v2_pool'
      WHEN spender = '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2' THEN 'aave_v3_pool'
      WHEN spender IN ('0xc3d688b66703497daa19211eedff47f25384cdc3','0x3afdc9bca9213a35503b077a6072f3d0d5ab0840',
                       '0xa17581a9e3356d9a858b789d68b4d866e593ae94','0x3d0bb1ccab520a66e607822fc55bc921738fafe3',
                       '0x5d409e56d886231adaf00c8775665ad0f9897b56') THEN 'compound_v3_comet'
      ELSE 'compound_v2_ctoken' END AS contract_group
  FROM raw
  WHERE spender IN ('0x3dfd23a6c5e8bbcfc9581d2e864a68feb6a076d3','0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9',
                    '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2',
                    '0xc3d688b66703497daa19211eedff47f25384cdc3','0x3afdc9bca9213a35503b077a6072f3d0d5ab0840',
                    '0xa17581a9e3356d9a858b789d68b4d866e593ae94','0x3d0bb1ccab520a66e607822fc55bc921738fafe3',
                    '0x5d409e56d886231adaf00c8775665ad0f9897b56',
                    '0x6c8c6b02e7b2be14d4fa6022dfd6d75921d90e4e','0x5d3a536e4d6dbd6114cc1ead35777bab948e3643','0x158079ee67fce2f58472a96584a73c7ab9ac95c1','0x39aa39c021dfbae8fac545936693ac917d5e7563','0xf650c3d88d12db855b8bf7d11be6c55a4e07dcc9','0xc11b1268c1a384e55c48c2391d8d480264a3a7f4','0xb3319f5d18bc0d84dd1b4825dcde5d5f7266d407','0xf5dce57282a584d2746faf1593d3121fcac444dc','0x35a18000230da775cac24873d00ff85bccded550','0x70e36f6bf80a52b3b46b3af8e106cc0ed743e8e4','0xccf4429db6322d5c611ee964527d42e5d685dd6a','0x12392f67bdf24fae0af363c24ac620a2f67dad86','0xface851a4921ce59e912d19329929ce6da6eb0c7','0x95b4ef2869ebd94beb4eee400a99824bf5dc325b','0x4b0181102a0112a2ef11abee5563bb4a3176c9d7','0xe65cdb6479bac1e22340e4e755fae7e509ecd06c','0x80a2ae356fc9ef4305676f7a3e2ed04e12c33946','0x041171993284df560249b57358f931d9eb7b925d','0x7713dd9ca933848f6819f38b8352d9a15ea73f67')
    AND LENGTH(amount_hex) = 66)
SELECT r.*, IF(STARTS_WITH(contract_group, 'aave'), 'aave', 'compound') AS protocol,
  amount_hex = '0x0000000000000000000000000000000000000000000000000000000000000000' AS is_zero,
  SUBSTR(amount_hex, 3, 1) IN ('8','9','a','b','c','d','e','f') AS is_unlimited,
  c.address IS NOT NULL AS is_contract
FROM r LEFT JOIN (SELECT DISTINCT address FROM `bigquery-public-data.crypto_ethereum.contracts`) c ON c.address = r.wallet;

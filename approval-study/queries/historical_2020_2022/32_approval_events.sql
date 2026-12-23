-- One row per eligible Approval log. Ethereum mainnet timestamps uniquely
-- identify canonical blocks. Preserve log_index for ordering within a block.
CREATE VIEW IF NOT EXISTS `dex-research.reference.approval_events_four_protocols` AS
WITH grants AS (
  SELECT block_time, tx_hash, log_index, wallet, path AS protocol,
         token, spender, amount_hex, is_unlimited
  FROM `dex-research.reference.approvals_routers_all_tokens_2020_2026`
  WHERE how = 'direct' AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
  UNION ALL
  SELECT block_time, tx_hash, log_index, wallet, protocol,
         token, spender, amount_hex, is_unlimited
  FROM `dex-research.reference.approvals_lending_2020_2026`
  WHERE how = 'direct' AND NOT is_zero AND NOT is_contract AND NOT is_bot_3sigma
)
SELECT g.*, b.number AS block_number, IF(is_unlimited, 'U', 'E') AS approval_type
FROM grants g
LEFT JOIN `bigquery-public-data.crypto_ethereum.blocks` b ON g.block_time = b.timestamp
WHERE DATE(block_time) BETWEEN '2020-05-01' AND '2026-02-28';

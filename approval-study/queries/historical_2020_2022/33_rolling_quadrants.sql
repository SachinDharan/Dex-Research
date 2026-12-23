-- One wallet per pair and complete trailing three-month window.
WITH events AS (
  SELECT wallet, protocol, DATE_TRUNC(DATE(block_time), MONTH) AS m, is_unlimited,
    FIRST_VALUE(STRUCT(protocol AS platform, approval_type AS kind)) OVER (
      PARTITION BY wallet ORDER BY block_time, log_index, tx_hash
    ) AS origin
  FROM `dex-research.reference.approval_events_four_protocols`
), monthly AS (
  SELECT wallet, origin, m, protocol, LOGICAL_OR(is_unlimited) AS u
  FROM events GROUP BY 1,2,3,4
), sides AS (
  SELECT wallet, origin, window_end, protocol, IF(LOGICAL_OR(u),'U','E') AS kind
  FROM monthly, UNNEST(GENERATE_DATE_ARRAY(m, DATE_ADD(m, INTERVAL 2 MONTH), INTERVAL 1 MONTH)) window_end
  WHERE window_end BETWEEN DATE '2020-07-01' AND DATE '2026-02-01'
  GROUP BY 1,2,3,4
), wallets AS (
  SELECT wallet, origin, window_end, ARRAY_AGG(STRUCT(protocol, kind)) AS grants
  FROM sides GROUP BY 1,2,3 HAVING COUNT(*) >= 2
), pairs AS (
  SELECT window_end, a.protocol AS platform_a, b.protocol AS platform_b,
    origin.platform AS first_platform, origin.kind AS first_type,
    CONCAT(a.kind,b.kind) AS quadrant
  FROM wallets, UNNEST(grants) a, UNNEST(grants) b
  WHERE a.protocol > b.protocol
), counts AS (
  SELECT window_end, platform_a, platform_b,
    first_platform, first_type,
    COUNT(*) AS wallets, COUNTIF(quadrant='UU') AS uu, COUNTIF(quadrant='EE') AS ee,
    COUNTIF(quadrant='UE') AS ue, COUNTIF(quadrant='EU') AS eu
  FROM pairs
  GROUP BY GROUPING SETS ((window_end,platform_a,platform_b,first_platform,first_type),
                          (window_end,platform_a,platform_b))
)
SELECT DATE_SUB(window_end, INTERVAL 2 MONTH) AS window_start, *,
  ROUND(100*uu/wallets,2) AS pct_uu, ROUND(100*ee/wallets,2) AS pct_ee,
  ROUND(100*ue/wallets,2) AS pct_ue, ROUND(100*eu/wallets,2) AS pct_eu
FROM counts ORDER BY platform_a DESC, platform_b DESC, window_end, first_platform, first_type;

-- ORDID 2026 Activity & Beneficiary Analysis (Jan - Oct 2026)
-- Project: magnetic-market-515020-m6 | Dataset: ordid2026 | Table: ORDID-2026-activities

-- 1. Monthly synthesis: activities, total reach, and demographic disaggregation
SELECT
  SAFE_CAST(Mois_Num AS INT64) AS mois_num,
  Mois,
  COUNT(*) AS nb_activites,
  SUM(SAFE_CAST(Total_Touches AS INT64)) AS personnes_touchees,
  SUM(SAFE_CAST(Hommes AS INT64)) AS hommes,
  SUM(SAFE_CAST(Femmes AS INT64)) AS femmes,
  SUM(SAFE_CAST(Filles AS INT64)) AS filles,
  SUM(SAFE_CAST(Garcons AS INT64)) AS garcons,
  SUM(SAFE_CAST(PVH AS INT64)) AS pvh,
  ROUND(AVG(SAFE_CAST(Total_Touches AS INT64)), 1) AS moyenne_par_activite
FROM
  `magnetic-market-515020-m6.ordid2026.ORDID-2026-activities`
GROUP BY
  mois_num,
  Mois
ORDER BY
  mois_num;

-- 2. Channel comparison: Online / Digital vs. Field / In-Person
WITH base AS (
  SELECT
    Canal,
    SAFE_CAST(Total_Touches AS INT64) AS total_touches,
    SAFE_CAST(Filles AS INT64) AS filles,
    SAFE_CAST(Garcons AS INT64) AS garcons
  FROM
    `magnetic-market-515020-m6.ordid2026.ORDID-2026-activities`
)
SELECT
  Canal,
  COUNT(*) AS nb_activites,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS part_activites_pct,
  SUM(total_touches) AS personnes_touchees,
  ROUND(SUM(total_touches) * 100.0 / SUM(SUM(total_touches)) OVER (), 1) AS part_portee_pct,
  SUM(COALESCE(filles, 0) + COALESCE(garcons, 0)) AS jeunes_touches
FROM
  base
GROUP BY
  Canal
ORDER BY
  personnes_touchees DESC;

-- 3. Data quality check: flag rows where total reach differs from demographic sum
SELECT
  Mois,
  Activite,
  SAFE_CAST(Total_Touches AS INT64) AS total_touches,
  (
    COALESCE(SAFE_CAST(Hommes AS INT64), 0)
    + COALESCE(SAFE_CAST(Femmes AS INT64), 0)
    + COALESCE(SAFE_CAST(Filles AS INT64), 0)
    + COALESCE(SAFE_CAST(Garcons AS INT64), 0)
  ) AS somme_demographique,
  (
    COALESCE(SAFE_CAST(Total_Touches AS INT64), 0)
    - (
      COALESCE(SAFE_CAST(Hommes AS INT64), 0)
      + COALESCE(SAFE_CAST(Femmes AS INT64), 0)
      + COALESCE(SAFE_CAST(Filles AS INT64), 0)
      + COALESCE(SAFE_CAST(Garcons AS INT64), 0)
    )
  ) AS ecart
FROM
  `magnetic-market-515020-m6.ordid2026.ORDID-2026-activities`
WHERE
  ABS(
    COALESCE(SAFE_CAST(Total_Touches AS INT64), 0)
    - (
      COALESCE(SAFE_CAST(Hommes AS INT64), 0)
      + COALESCE(SAFE_CAST(Femmes AS INT64), 0)
      + COALESCE(SAFE_CAST(Filles AS INT64), 0)
      + COALESCE(SAFE_CAST(Garcons AS INT64), 0)
    )
  ) > 0
ORDER BY
  SAFE_CAST(Mois_Num AS INT64);

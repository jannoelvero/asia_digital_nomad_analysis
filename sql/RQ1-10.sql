-- RQ1: Internet Speed and Price Level

USE asia_digital_nomad_db;

SELECT
    d.destination_id,
    c.country,
    d.destination,
    con.download_mbps,
    p.price_level_index
FROM destinations d
JOIN countries c
    ON d.iso3 = c.iso3
JOIN connectivity con
    ON d.destination_id = con.destination_id
JOIN price_level p
    ON d.iso3 = p.iso3
WHERE con.download_mbps IS NOT NULL
    AND p.price_level_index IS NOT NULL;
    
    SELECT
    COUNT(*) AS observations,
    ROUND(AVG(con.download_mbps), 2) AS avg_download_mbps,
    ROUND(MIN(con.download_mbps), 2) AS min_download_mbps,
    ROUND(MAX(con.download_mbps), 2) AS max_download_mbps,
    ROUND(AVG(p.price_level_index), 2) AS avg_price_level
FROM destinations d
JOIN connectivity con
    ON d.destination_id = con.destination_id
JOIN price_level p
    ON d.iso3 = p.iso3
WHERE con.download_mbps IS NOT NULL
    AND p.price_level_index IS NOT NULL;
    
-- There is a statistically significant, moderately strong positive relationship between internet download speed and price level.
-- In this dataset, destinations associated with higher price levels tend to have faster internet speeds. However, this is an association, not evidence that higher prices cause faster internet.
    
-- RQ2: Disaster Risk and Hotel Availability

SELECT
    d.destination_id,
    c.country,
    d.destination,
    dr.world_risk_index,
    a.mapped_hotels_5km
FROM countries c
JOIN destinations d
    ON c.iso3 = d.iso3
JOIN disaster_risk dr
    ON c.iso3 = dr.iso3
JOIN accommodation a
    ON d.destination_id = a.destination_id
WHERE dr.world_risk_index IS NOT NULL
    AND a.mapped_hotels_5km IS NOT NULL;

SELECT
    COUNT(*) AS observations
FROM countries c
JOIN destinations d
    ON c.iso3 = d.iso3
JOIN disaster_risk dr
    ON c.iso3 = dr.iso3
JOIN accommodation a
    ON d.destination_id = a.destination_id
WHERE dr.world_risk_index IS NOT NULL
    AND a.mapped_hotels_5km IS NOT NULL;

SELECT
    COUNT(*) AS observations,
    ROUND(AVG(dr.world_risk_index), 2) AS avg_world_risk_index,
    ROUND(MIN(dr.world_risk_index), 2) AS min_world_risk_index,
    ROUND(MAX(dr.world_risk_index), 2) AS max_world_risk_index,
    ROUND(AVG(a.mapped_hotels_5km), 2) AS avg_mapped_hotels
FROM countries c
JOIN destinations d
    ON c.iso3 = d.iso3
JOIN disaster_risk dr
    ON c.iso3 = dr.iso3
JOIN accommodation a
    ON d.destination_id = a.destination_id
WHERE dr.world_risk_index IS NOT NULL
    AND a.mapped_hotels_5km IS NOT NULL;
-- There is a weak negative relationship between disaster risk and mapped hotel availability, but the relationship is not statistically significant.

-- Therefore, our dataset does not provide sufficient evidence that destinations in countries with higher disaster risk systematically have fewer mapped hotels nearby.

-- RQ3: Do affordable and expensive destinations differ in internet speed?
SELECT
    CASE
        WHEN p.price_level_index <= 33.62438609007972
            THEN 'Affordable'
        ELSE 'Expensive'
    END AS price_group,

    COUNT(*) AS destinations,

    ROUND(AVG(con.download_mbps), 2) AS avg_download_mbps,

    ROUND(MIN(con.download_mbps), 2) AS min_download_mbps,

    ROUND(MAX(con.download_mbps), 2) AS max_download_mbps

FROM destinations d

JOIN connectivity con
    ON d.destination_id = con.destination_id

JOIN price_level p
    ON d.iso3 = p.iso3

WHERE con.download_mbps IS NOT NULL
    AND p.price_level_index IS NOT NULL

GROUP BY price_group

ORDER BY price_group;
-- Higher priced destinations tend to provide faster internet connectivity, although some affordable destinations also achieve very high speeds.

-- RQ4: Political Stability and Price Level
SELECT
    c.country,
    c.iso3,
    g.political_stability_score,
    p.price_level_index
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN price_level p
    ON c.iso3 = p.iso3
WHERE g.political_stability_score IS NOT NULL
    AND p.price_level_index IS NOT NULL
ORDER BY c.country;

SELECT
    COUNT(*) AS countries,
    ROUND(AVG(g.political_stability_score), 2)
        AS avg_political_stability,
    ROUND(MIN(g.political_stability_score), 2)
        AS min_political_stability,
    ROUND(MAX(g.political_stability_score), 2)
        AS max_political_stability,
    ROUND(AVG(p.price_level_index), 2)
        AS avg_price_level
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN price_level p
    ON c.iso3 = p.iso3
WHERE g.political_stability_score IS NOT NULL
    AND p.price_level_index IS NOT NULL;
    
-- There is a weak to moderate positive relationship between political stability and price level.

-- Because p = 0.0476 is slightly below 0.05, we reject the null hypothesis. Countries with higher political stability scores tend to have higher price levels in this dataset.

-- However, the result is borderline statistically significant, so we should interpret it cautiously rather than describing the relationship as strong.

-- RQ5: CPI score and UHC service coverage

SELECT
    COUNT(*) AS countries,
    ROUND(AVG(g.cpi_score), 2) AS avg_cpi_score,
    ROUND(MIN(g.cpi_score), 2) AS min_cpi_score,
    ROUND(MAX(g.cpi_score), 2) AS max_cpi_score,
    ROUND(AVG(h.uhc_service_coverage_index), 2) AS avg_uhc_index
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE g.cpi_score IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL;
    
SELECT
    ROUND(AVG(g.cpi_score), 2) AS avg_cpi_score,
    ROUND(MIN(g.cpi_score), 2) AS min_cpi_score,
    ROUND(MAX(g.cpi_score), 2) AS max_cpi_score,
    ROUND(AVG(h.uhc_service_coverage_index), 2) AS avg_uhc_index
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE g.cpi_score IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL;
-- There is a moderate positive and statistically significant relationship between CPI score and UHC service coverage.

-- Since a higher CPI score represents a better perceived corruption position, countries with higher CPI scores tend to have higher universal healthcare service coverage in this dataset.

-- RQ6 Political stability and UHC service coverage
SELECT
    COUNT(*) AS countries,
    ROUND(AVG(g.political_stability_score), 2)
        AS avg_political_stability,
    ROUND(MIN(g.political_stability_score), 2)
        AS min_political_stability,
    ROUND(MAX(g.political_stability_score), 2)
        AS max_political_stability,
    ROUND(AVG(h.uhc_service_coverage_index), 2)
        AS avg_uhc_index
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE g.political_stability_score IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL;

SELECT
    ROUND(AVG(g.political_stability_score), 2)
        AS avg_political_stability,
    ROUND(MIN(g.political_stability_score), 2)
        AS min_political_stability,
    ROUND(MAX(g.political_stability_score), 2)
        AS max_political_stability,
    ROUND(AVG(h.uhc_service_coverage_index), 2)
        AS avg_uhc_index
FROM countries c
JOIN governance g
    ON c.iso3 = g.iso3
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE g.political_stability_score IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL;

-- There is a moderate positive and statistically significant relationship between political stability and UHC service coverage.

-- Countries with higher political stability scores tend to have higher UHC service coverage in this dataset. Again, this indicates an association, not causation.

-- RQ7: Disaster Risk and Healthcare Coverage

SELECT
    COUNT(*) AS countries,
    ROUND(AVG(dr.world_risk_index), 2)
        AS avg_world_risk_index,
    ROUND(MIN(dr.world_risk_index), 2)
        AS min_world_risk_index,
    ROUND(MAX(dr.world_risk_index), 2)
        AS max_world_risk_index,
    ROUND(AVG(h.uhc_service_coverage_index), 2)
        AS avg_uhc_index
FROM countries c
JOIN disaster_risk dr
    ON c.iso3 = dr.iso3
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE dr.world_risk_index IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL;

-- There is a weak negative relationship between disaster risk and UHC service coverage.

-- However, the relationship is not statistically significant because p = 0.2726 is greater than 0.05.

-- Therefore, we fail to reject H0. This dataset does not provide sufficient evidence that countries with higher disaster risk systematically have lower UHC service coverage.


-- RQ8: Disaster Risk and Political Stability

SELECT
    COUNT(*) AS countries,
    ROUND(AVG(dr.world_risk_index), 2)
        AS avg_world_risk_index,
    ROUND(MIN(dr.world_risk_index), 2)
        AS min_world_risk_index,
    ROUND(MAX(dr.world_risk_index), 2)
        AS max_world_risk_index,
    ROUND(AVG(g.political_stability_score), 2)
        AS avg_political_stability
FROM countries c
JOIN disaster_risk dr
    ON c.iso3 = dr.iso3
JOIN governance g
    ON c.iso3 = g.iso3
WHERE dr.world_risk_index IS NOT NULL
    AND g.political_stability_score IS NOT NULL;

-- There is a moderate negative and statistically significant relationship between disaster risk and political stability.

-- Countries with higher World Risk Index values tend to have lower political stability scores. Since the p value is below 0.05, we reject H0.

-- RQ9: Are international tourist arrivals significantly associated with mapped hotel availability across Asian countries?

SELECT
    c.country,
    c.iso3,
    ta.international_tourist_arrivals,
    SUM(a.mapped_hotels_5km) AS total_mapped_hotels
FROM countries c
JOIN tourist_arrivals ta
    ON c.iso3 = ta.iso3
JOIN destinations d
    ON c.iso3 = d.iso3
JOIN accommodation a
    ON d.destination_id = a.destination_id
WHERE ta.tourist_arrivals_year = 2018
GROUP BY
    c.country,
    c.iso3,
    ta.international_tourist_arrivals
ORDER BY
    ta.international_tourist_arrivals DESC;

-- There is a moderate positive and statistically significant association between international tourist arrivals and mapped hotel availability.

-- Countries with higher international tourist arrivals tend to have more mapped hotels across the destinations included in our dataset.

-- The test statistic of 4.3351 is greater than the upper critical value of 2.0211, placing it in the rejection region. This agrees with the very small p value.

-- Therefore, we reject H0.

-- RQ10 Is destination internet download speed significantly associated with national UHC coverage?

SELECT
    c.country,
    c.iso3,
    ROUND(AVG(co.download_mbps), 2) AS avg_download_mbps,
    h.uhc_service_coverage_index
FROM countries c
JOIN destinations d
    ON c.iso3 = d.iso3
JOIN connectivity co
    ON d.destination_id = co.destination_id
JOIN healthcare h
    ON c.iso3 = h.iso3
WHERE co.download_mbps IS NOT NULL
    AND h.uhc_service_coverage_index IS NOT NULL
GROUP BY
    c.country,
    c.iso3,
    h.uhc_service_coverage_index
ORDER BY avg_download_mbps DESC;
SELECT
    COUNT(*) AS countries,
    ROUND(AVG(country_data.avg_download_mbps), 2)
        AS avg_download_mbps,
    ROUND(MIN(country_data.avg_download_mbps), 2)
        AS min_download_mbps,
    ROUND(MAX(country_data.avg_download_mbps), 2)
        AS max_download_mbps,
    ROUND(AVG(country_data.uhc_service_coverage_index), 2)
        AS avg_uhc_index
FROM (
    SELECT
        c.iso3,
        AVG(co.download_mbps) AS avg_download_mbps,
        h.uhc_service_coverage_index
    FROM countries c
    JOIN destinations d
        ON c.iso3 = d.iso3
    JOIN connectivity co
        ON d.destination_id = co.destination_id
    JOIN healthcare h
        ON c.iso3 = h.iso3
    WHERE co.download_mbps IS NOT NULL
        AND h.uhc_service_coverage_index IS NOT NULL
    GROUP BY
        c.iso3,
        h.uhc_service_coverage_index
) AS country_data;

CREATE OR REPLACE VIEW tableau_destination_overview AS

SELECT
    d.destination_id,
    d.destination,
    c.country,
    d.iso3,
    c.region,
    d.latitude,
    d.longitude,

    co.download_mbps,
    co.upload_mbps,
    co.latency_ms,

    a.mapped_hotels_5km,

    p.price_level_index,

    cl.average_temperature_c,
    cl.average_annual_precipitation_mm,

    ac.beach_available,
    ac.surfing_available,
    ac.diving_available,
    ac.hiking_available,
    ac.cycling_available,
    ac.nature_access_available,
    ac.nightlife_available

FROM destinations d

LEFT JOIN countries c
    ON d.iso3 = c.iso3

LEFT JOIN connectivity co
    ON d.destination_id = co.destination_id

LEFT JOIN accommodation a
    ON d.destination_id = a.destination_id

LEFT JOIN price_level p
    ON d.iso3 = p.iso3

LEFT JOIN climate cl
    ON d.destination_id = cl.destination_id

LEFT JOIN activities ac
    ON d.destination_id = ac.destination_id;
SELECT COUNT(*) AS rows_count
FROM tableau_destination_overview;
SELECT *
FROM tableau_destination_overview
LIMIT 5;
DESCRIBE governance;
DESCRIBE healthcare;
DESCRIBE disaster_risk;
DESCRIBE tourist_arrivals;

CREATE OR REPLACE VIEW tableau_country_overview AS

SELECT
    c.country,
    c.iso3,
    c.region,

    g.cpi_score,
    g.cpi_rank,
    g.government_effectiveness_score,
    g.political_stability_score,
    g.rule_of_law_score,

    h.health_expenditure_per_capita_usd,
    h.physicians_per_1000,
    h.uhc_service_coverage_index,

    dr.world_risk_index,
    dr.disaster_exposure,
    dr.disaster_vulnerability,
    dr.disaster_susceptibility,
    dr.lack_of_coping_capacity,
    dr.lack_of_adaptive_capacity,

    p.price_level_index,

    ta.international_tourist_arrivals,
    ta.tourist_arrivals_year

FROM countries c

LEFT JOIN governance g
    ON c.iso3 = g.iso3

LEFT JOIN healthcare h
    ON c.iso3 = h.iso3

LEFT JOIN disaster_risk dr
    ON c.iso3 = dr.iso3

LEFT JOIN price_level p
    ON c.iso3 = p.iso3

LEFT JOIN tourist_arrivals ta
    ON c.iso3 = ta.iso3;

SELECT COUNT(*) AS rows_count
FROM tableau_country_overview;
SELECT *
FROM tableau_country_overview
LIMIT 5;









    
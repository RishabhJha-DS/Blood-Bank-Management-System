-- ============================================================
-- Blood Bank Management System | Oracle SQL
-- 03_queries.sql : joins, aggregates, GROUP BY / HAVING, subqueries
-- ============================================================

-- 10.1 Inner join: every donor with the branch they registered at
SELECT d.donor_id, d.name, d.blood_group, b.branch_name, b.city
FROM DONOR d
JOIN BRANCH b ON d.registered_branch_id = b.branch_id
ORDER BY b.branch_name, d.name;

-- 10.2 Multi-table join (5 tables): donor -> screening -> donation -> blood unit -> storage branch
SELECT dn.name AS donor_name, dt.donation_id, dt.donation_date,
       bu.unit_id, bu.status, br.branch_name AS storage_branch
FROM DONOR dn
JOIN ELIGIBILITY_SCREENING es ON es.donor_id = dn.donor_id
JOIN DONATION dt              ON dt.screening_id = es.screening_id
JOIN BLOOD_UNIT bu            ON bu.donation_id = dt.donation_id
JOIN BRANCH br                ON br.branch_id = bu.storage_branch_id
ORDER BY dt.donation_date;

-- 10.3 Left outer join: every camp and how many donations it produced (including zero)
SELECT c.camp_id, c.camp_name, COUNT(d.donation_id) AS donations_collected
FROM DONATION_CAMP c
LEFT JOIN DONATION d ON d.camp_id = c.camp_id
GROUP BY c.camp_id, c.camp_name
ORDER BY donations_collected DESC;

-- 10.4 Join: which hospital received which physical blood unit, and when
SELECT h.hospital_name, br.request_id, bu.unit_id, bu.blood_group,
       iss.issue_date
FROM ISSUANCE iss
JOIN BLOOD_REQUEST br ON br.request_id = iss.request_id
JOIN HOSPITAL h       ON h.hospital_id = br.hospital_id
JOIN BLOOD_UNIT bu    ON bu.unit_id = iss.unit_id
ORDER BY iss.issue_date;

-- 10.5 Aggregate functions: overall donation statistics
SELECT COUNT(*) AS total_donations,
       SUM(quantity_ml) AS total_volume_ml,
       ROUND(AVG(quantity_ml), 2) AS avg_volume_ml,
       MIN(donation_date) AS earliest_donation,
       MAX(donation_date) AS latest_donation
FROM DONATION;

-- 10.6 GROUP BY: available blood units per blood group
SELECT blood_group, COUNT(*) AS units_available
FROM BLOOD_UNIT
WHERE status = 'Available'
GROUP BY blood_group
ORDER BY blood_group;

-- 10.7 GROUP BY + HAVING: branches with more than 2 registered donors
SELECT b.branch_name, COUNT(d.donor_id) AS donor_count
FROM BRANCH b
JOIN DONOR d ON d.registered_branch_id = b.branch_id
GROUP BY b.branch_name
HAVING COUNT(d.donor_id) > 2
ORDER BY donor_count DESC;

-- 10.8 GROUP BY + HAVING + JOIN: hospitals whose total requested quantity exceeds 350 ml
SELECT h.hospital_name, SUM(r.quantity_requested) AS total_requested_ml
FROM HOSPITAL h
JOIN BLOOD_REQUEST r ON r.hospital_id = h.hospital_id
GROUP BY h.hospital_name
HAVING SUM(r.quantity_requested) > 350
ORDER BY total_requested_ml DESC;

-- 10.9 Non-correlated subquery: donors never screened as ineligible
SELECT name, blood_group
FROM DONOR
WHERE donor_id NOT IN (
    SELECT donor_id FROM ELIGIBILITY_SCREENING WHERE is_eligible = 'N'
);

-- 10.10 Subquery with comparison: units whose donation volume was above the overall average
SELECT bu.unit_id, bu.blood_group, d.quantity_ml
FROM BLOOD_UNIT bu
JOIN DONATION d ON d.donation_id = bu.donation_id
WHERE d.quantity_ml > (SELECT AVG(quantity_ml) FROM DONATION);

-- 10.11 Correlated subquery: branches with at least one Critical-urgency request
SELECT b.branch_name
FROM BRANCH b
WHERE EXISTS (
    SELECT 1 FROM BLOOD_REQUEST r
    WHERE r.branch_id = b.branch_id AND r.urgency_level = 'Critical'
);

-- 10.12 Subquery in FROM (inline view): rank branches by number of units stored
SELECT branch_name, unit_count
FROM (
    SELECT b.branch_name, COUNT(bu.unit_id) AS unit_count
    FROM BRANCH b
    JOIN BLOOD_UNIT bu ON bu.storage_branch_id = b.branch_id
    GROUP BY b.branch_name
)
ORDER BY unit_count DESC;

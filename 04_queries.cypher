// ============================================================
// Blood Bank Management System | Neo4j (Cypher)
// 04_queries.cypher : Cypher equivalents of the 12 Oracle queries
// Numbered to match 03_queries.sql (10.x -> 19.x)
// ============================================================

// 19.1 Equivalent of inner join
MATCH (d:Donor)-[:REGISTERED_AT]->(b:Branch)
RETURN d.donor_id, d.name, d.blood_group, b.branch_name, b.city
ORDER BY b.branch_name, d.name;

// 19.2 Equivalent of the multi-table join: one pattern walks
// Donor -> Screening -> Donation -> BloodUnit -> Branch
MATCH (dn:Donor)-[:UNDERWENT]->(:Screening)-[:RESULTED_IN]->(d:Donation)-[:PRODUCED]->(u:BloodUnit)<-[:STORES]-(br:Branch)
RETURN dn.name AS donor_name, d.donation_id, d.donation_date, u.unit_id,
       u.status, br.branch_name AS storage_branch
ORDER BY d.donation_date;

// 19.3 Equivalent of left outer join: OPTIONAL MATCH
MATCH (c:DonationCamp)
OPTIONAL MATCH (c)-[:VENUE_FOR]->(d:Donation)
RETURN c.camp_id, c.camp_name, count(d) AS donations_collected
ORDER BY donations_collected DESC;

// 19.4 Traceability: which hospital received which unit, and when
// (issue_date is read directly off the ISSUED_TO relationship)
MATCH (h:Hospital)-[:SUBMITTED]->(r:BloodRequest)<-[i:ISSUED_TO]-(u:BloodUnit)
RETURN h.hospital_name, r.request_id, u.unit_id, u.blood_group, i.issue_date
ORDER BY i.issue_date;

// 19.5 Aggregate functions
MATCH (d:Donation)
RETURN count(d) AS total_donations, sum(d.quantity_ml) AS total_volume_ml,
       round(avg(d.quantity_ml), 2) AS avg_volume_ml,
       min(d.donation_date) AS earliest_donation, max(d.donation_date) AS latest_donation;

// 19.6 GROUP BY equivalent
MATCH (u:BloodUnit {status: 'Available'})
RETURN u.blood_group, count(*) AS units_available
ORDER BY u.blood_group;

// 19.7 GROUP BY + HAVING equivalent (WITH ... WHERE replaces HAVING)
MATCH (b:Branch)<-[:REGISTERED_AT]-(d:Donor)
WITH b, count(d) AS donor_count
WHERE donor_count > 2
RETURN b.branch_name, donor_count
ORDER BY donor_count DESC;

// 19.8 GROUP BY + HAVING + traversal
MATCH (h:Hospital)-[:SUBMITTED]->(r:BloodRequest)
WITH h, sum(r.quantity_requested) AS total_requested_ml
WHERE total_requested_ml > 350
RETURN h.hospital_name, total_requested_ml
ORDER BY total_requested_ml DESC;

// 19.9 Subquery equivalent (non-correlated): donors never screened as ineligible
MATCH (d:Donor)
WHERE NOT EXISTS { (d)-[:UNDERWENT]->(:Screening {is_eligible: false}) }
RETURN d.name, d.blood_group;

// 19.10 Subquery equivalent with comparison: CALL {} computes the scalar once
CALL { MATCH (all_d:Donation) RETURN avg(all_d.quantity_ml) AS avg_qty }
MATCH (u:BloodUnit)<-[:PRODUCED]-(d:Donation)
WHERE d.quantity_ml > avg_qty
RETURN u.unit_id, u.blood_group, d.quantity_ml;

// 19.11 Correlated subquery equivalent: branches with at least one Critical request
MATCH (b:Branch)
WHERE EXISTS { (b)-[:RECEIVED]->(:BloodRequest {urgency_level: 'Critical'}) }
RETURN b.branch_name;

// 19.12 Inline-view / ranking equivalent
MATCH (b:Branch)-[:STORES]->(u:BloodUnit)
WITH b.branch_name AS branch_name, count(u) AS unit_count
RETURN branch_name, unit_count
ORDER BY unit_count DESC;

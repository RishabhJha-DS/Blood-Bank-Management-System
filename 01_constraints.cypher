// ============================================================
// Blood Bank Management System | Neo4j (Cypher)
// 01_constraints.cypher : uniqueness constraints
// Neo4j is schema-optional, so there is no CREATE TABLE step.
// Declaring uniqueness constraints on each label's identifying
// property is the closest equivalent of "database creation".
// Issuance is NOT a node: it becomes the ISSUED_TO relationship.
// ============================================================

CREATE CONSTRAINT branch_id_unique IF NOT EXISTS FOR (b:Branch) REQUIRE b.branch_id IS UNIQUE;
CREATE CONSTRAINT donor_id_unique IF NOT EXISTS FOR (d:Donor) REQUIRE d.donor_id IS UNIQUE;
CREATE CONSTRAINT camp_id_unique IF NOT EXISTS FOR (c:DonationCamp) REQUIRE c.camp_id IS UNIQUE;
CREATE CONSTRAINT screening_id_unique IF NOT EXISTS FOR (s:Screening) REQUIRE s.screening_id IS UNIQUE;
CREATE CONSTRAINT donation_id_unique IF NOT EXISTS FOR (dn:Donation) REQUIRE dn.donation_id IS UNIQUE;
CREATE CONSTRAINT unit_id_unique IF NOT EXISTS FOR (u:BloodUnit) REQUIRE u.unit_id IS UNIQUE;
CREATE CONSTRAINT hospital_id_unique IF NOT EXISTS FOR (h:Hospital) REQUIRE h.hospital_id IS UNIQUE;
CREATE CONSTRAINT request_id_unique IF NOT EXISTS FOR (r:BloodRequest) REQUIRE r.request_id IS UNIQUE;

SHOW CONSTRAINTS;

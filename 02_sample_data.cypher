// ============================================================
// Blood Bank Management System | Neo4j (Cypher)
// 02_sample_data.cypher : same sample data as the Oracle version
// (same IDs, same values) so both implementations can be compared.
// Each node is created together with its relationship in a single
// statement, unlike Oracle's INSERT-then-foreign-key pattern.
// ============================================================

// ---- Branches and hospitals ----
CREATE (:Branch {branch_id: 1, branch_name: 'Chennai Central Blood Bank', city: 'Chennai', state: 'Tamil Nadu', address: '12 Anna Salai', contact_number: '9840012345', email: 'chennai.central@bloodbank.org', license_number: 'TN-BB-001'});
CREATE (:Branch {branch_id: 2, branch_name: 'Coimbatore Blood Bank', city: 'Coimbatore', state: 'Tamil Nadu', address: '45 RS Puram', contact_number: '9840023456', email: 'coimbatore@bloodbank.org', license_number: 'TN-BB-002'});
CREATE (:Branch {branch_id: 3, branch_name: 'Madurai Blood Bank', city: 'Madurai', state: 'Tamil Nadu', address: '78 KK Nagar', contact_number: '9840034567', email: 'madurai@bloodbank.org', license_number: 'TN-BB-003'});

CREATE (:Hospital {hospital_id: 101, hospital_name: 'Apollo General Hospital', city: 'Chennai', address: '21 Greams Road', contact_number: '9845011111', email: 'contact@apollochennai.org', registration_number: 'HOSP-REG-101'});
CREATE (:Hospital {hospital_id: 102, hospital_name: 'Kovai Medical Center', city: 'Coimbatore', address: '99 Avinashi Road', contact_number: '9845022222', email: 'contact@kmc.org', registration_number: 'HOSP-REG-102'});
CREATE (:Hospital {hospital_id: 103, hospital_name: 'Meenakshi Mission Hospital', city: 'Madurai', address: '5 Lake Area', contact_number: '9845033333', email: 'contact@meenakshimission.org', registration_number: 'HOSP-REG-103'});

// ---- Donors (REGISTERED_AT) ----
MATCH (b:Branch {branch_id: 1}) CREATE (:Donor {donor_id: 1001, name: 'Rishabh Jha', dob: date('1995-03-14'), gender: 'Male', blood_group: 'O+', phone: '9900011111', email: 'rishabh@email.com', address: '10 Adyar', registration_date: date('2025-01-10')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 1}) CREATE (:Donor {donor_id: 1002, name: 'Divya Shree', dob: date('1998-07-22'), gender: 'Female', blood_group: 'A+', phone: '9900022222', email: 'divya.s@email.com', address: '22 T Nagar', registration_date: date('2025-01-12')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 1}) CREATE (:Donor {donor_id: 1003, name: 'Rahul Menon', dob: date('1992-11-05'), gender: 'Male', blood_group: 'B+', phone: '9900033333', email: 'rahul.m@email.com', address: '5 Velachery', registration_date: date('2025-01-15')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 2}) CREATE (:Donor {donor_id: 1004, name: 'Priya Raman', dob: date('2000-02-18'), gender: 'Female', blood_group: 'O-', phone: '9900044444', email: 'priya.r@email.com', address: '9 RS Puram', registration_date: date('2025-02-01')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 2}) CREATE (:Donor {donor_id: 1005, name: 'Suresh Babu', dob: date('1988-09-30'), gender: 'Male', blood_group: 'AB+', phone: '9900055555', email: 'suresh.b@email.com', address: '14 Peelamedu', registration_date: date('2025-02-03')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 3}) CREATE (:Donor {donor_id: 1006, name: 'Kavya Lakshmi', dob: date('1996-05-12'), gender: 'Female', blood_group: 'A-', phone: '9900066666', email: 'kavya.l@email.com', address: '3 KK Nagar', registration_date: date('2025-02-20')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 3}) CREATE (:Donor {donor_id: 1007, name: 'Vignesh Iyer', dob: date('1994-12-25'), gender: 'Male', blood_group: 'B-', phone: '9900077777', email: 'vignesh.i@email.com', address: '17 Anna Nagar', registration_date: date('2025-02-22')})-[:REGISTERED_AT]->(b);
MATCH (b:Branch {branch_id: 1}) CREATE (:Donor {donor_id: 1008, name: 'Meera Nair', dob: date('1999-04-08'), gender: 'Female', blood_group: 'O+', phone: '9900088888', email: 'meera.n@email.com', address: '8 Adyar', registration_date: date('2025-03-01')})-[:REGISTERED_AT]->(b);

// ---- Donation camps (ORGANIZED) ----
MATCH (b:Branch {branch_id: 1}) CREATE (b)-[:ORGANIZED]->(:DonationCamp {camp_id: 201, camp_name: 'Anna University Camp', location: 'Anna University Campus, Chennai', camp_date: date('2025-03-15'), organizer_name: 'NSS Unit'});
MATCH (b:Branch {branch_id: 2}) CREATE (b)-[:ORGANIZED]->(:DonationCamp {camp_id: 202, camp_name: 'PSG Tech Camp', location: 'PSG College, Coimbatore', camp_date: date('2025-03-20'), organizer_name: 'Rotary Club'});

// ---- Eligibility screenings (UNDERWENT) ----
MATCH (d:Donor {donor_id: 1001}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3001, screening_date: date('2025-03-15'), hemoglobin: 14.5, blood_pressure: '120/80', weight: 72.5, temperature: 36.8, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1002}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3002, screening_date: date('2025-01-12'), hemoglobin: 13.8, blood_pressure: '118/76', weight: 58.0, temperature: 36.7, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1003}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3003, screening_date: date('2025-01-15'), hemoglobin: 15.1, blood_pressure: '122/82', weight: 80.2, temperature: 37.0, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1004}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3004, screening_date: date('2025-03-20'), hemoglobin: 13.5, blood_pressure: '110/70', weight: 55.5, temperature: 36.6, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1005}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3005, screening_date: date('2025-02-05'), hemoglobin: 14.9, blood_pressure: '124/84', weight: 78.0, temperature: 36.9, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1006}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3006, screening_date: date('2025-02-22'), hemoglobin: 14.0, blood_pressure: '116/74', weight: 60.0, temperature: 36.8, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1007}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3007, screening_date: date('2025-02-24'), hemoglobin: 15.3, blood_pressure: '128/86', weight: 75.0, temperature: 37.1, is_eligible: true, remarks: 'Fit to donate'});
MATCH (d:Donor {donor_id: 1008}) CREATE (d)-[:UNDERWENT]->(:Screening {screening_id: 3008, screening_date: date('2025-03-02'), hemoglobin: 10.8, blood_pressure: '100/64', weight: 48.0, temperature: 36.5, is_eligible: false, remarks: 'Low hemoglobin, deferred'});

// ---- Donations (RESULTED_IN, PROCESSED, VENUE_FOR) ----
// Screening 3008 is ineligible, so donor 1008 has no donation.
MATCH (s:Screening {screening_id: 3001}), (b:Branch {branch_id: 1}), (c:DonationCamp {camp_id: 201})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4001, donation_date: date('2025-03-15'), quantity_ml: 350}),
       (b)-[:PROCESSED]->(dn), (c)-[:VENUE_FOR]->(dn);
MATCH (s:Screening {screening_id: 3002}), (b:Branch {branch_id: 1})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4002, donation_date: date('2025-01-12'), quantity_ml: 350}),
       (b)-[:PROCESSED]->(dn);
MATCH (s:Screening {screening_id: 3003}), (b:Branch {branch_id: 1})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4003, donation_date: date('2025-01-15'), quantity_ml: 450}),
       (b)-[:PROCESSED]->(dn);
MATCH (s:Screening {screening_id: 3004}), (b:Branch {branch_id: 2}), (c:DonationCamp {camp_id: 202})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4004, donation_date: date('2025-03-20'), quantity_ml: 350}),
       (b)-[:PROCESSED]->(dn), (c)-[:VENUE_FOR]->(dn);
MATCH (s:Screening {screening_id: 3005}), (b:Branch {branch_id: 2})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4005, donation_date: date('2025-02-05'), quantity_ml: 450}),
       (b)-[:PROCESSED]->(dn);
MATCH (s:Screening {screening_id: 3006}), (b:Branch {branch_id: 3})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4006, donation_date: date('2025-02-22'), quantity_ml: 350}),
       (b)-[:PROCESSED]->(dn);
MATCH (s:Screening {screening_id: 3007}), (b:Branch {branch_id: 3})
CREATE (s)-[:RESULTED_IN]->(dn:Donation {donation_id: 4007, donation_date: date('2025-02-24'), quantity_ml: 350}),
       (b)-[:PROCESSED]->(dn);

// ---- Blood units (PRODUCED, STORES) ----
MATCH (dn:Donation {donation_id: 4001}), (b:Branch {branch_id: 1})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5001, blood_group: 'O+', component_type: 'Whole Blood', collection_date: date('2025-03-15'), expiry_date: date('2025-04-26'), status: 'Issued'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4002}), (b:Branch {branch_id: 1})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5002, blood_group: 'A+', component_type: 'Whole Blood', collection_date: date('2025-01-12'), expiry_date: date('2025-02-23'), status: 'Issued'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4003}), (b:Branch {branch_id: 1})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5003, blood_group: 'B+', component_type: 'Plasma', collection_date: date('2025-01-15'), expiry_date: date('2026-01-15'), status: 'Available'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4004}), (b:Branch {branch_id: 2})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5004, blood_group: 'O-', component_type: 'Whole Blood', collection_date: date('2025-03-20'), expiry_date: date('2025-05-01'), status: 'Issued'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4005}), (b:Branch {branch_id: 2})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5005, blood_group: 'AB+', component_type: 'Platelets', collection_date: date('2025-02-05'), expiry_date: date('2025-02-10'), status: 'Expired'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4006}), (b:Branch {branch_id: 3})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5006, blood_group: 'A-', component_type: 'Whole Blood', collection_date: date('2025-02-22'), expiry_date: date('2025-04-05'), status: 'Available'}), (b)-[:STORES]->(u);
MATCH (dn:Donation {donation_id: 4007}), (b:Branch {branch_id: 3})
CREATE (dn)-[:PRODUCED]->(u:BloodUnit {unit_id: 5007, blood_group: 'B-', component_type: 'Whole Blood', collection_date: date('2025-02-24'), expiry_date: date('2025-04-07'), status: 'Reserved'}), (b)-[:STORES]->(u);

// ---- Blood requests (SUBMITTED, RECEIVED) ----
MATCH (h:Hospital {hospital_id: 101}), (b:Branch {branch_id: 1})
CREATE (h)-[:SUBMITTED]->(r:BloodRequest {request_id: 6001, request_date: date('2025-03-18'), blood_group_needed: 'O+', quantity_requested: 350, urgency_level: 'Critical', status: 'Fulfilled'}), (b)-[:RECEIVED]->(r);
MATCH (h:Hospital {hospital_id: 101}), (b:Branch {branch_id: 1})
CREATE (h)-[:SUBMITTED]->(r:BloodRequest {request_id: 6002, request_date: date('2025-01-20'), blood_group_needed: 'A+', quantity_requested: 350, urgency_level: 'High', status: 'Fulfilled'}), (b)-[:RECEIVED]->(r);
MATCH (h:Hospital {hospital_id: 102}), (b:Branch {branch_id: 2})
CREATE (h)-[:SUBMITTED]->(r:BloodRequest {request_id: 6003, request_date: date('2025-03-22'), blood_group_needed: 'O-', quantity_requested: 350, urgency_level: 'Critical', status: 'Fulfilled'}), (b)-[:RECEIVED]->(r);
MATCH (h:Hospital {hospital_id: 103}), (b:Branch {branch_id: 3})
CREATE (h)-[:SUBMITTED]->(r:BloodRequest {request_id: 6004, request_date: date('2025-02-26'), blood_group_needed: 'A-', quantity_requested: 350, urgency_level: 'Medium', status: 'Pending'}), (b)-[:RECEIVED]->(r);
MATCH (h:Hospital {hospital_id: 102}), (b:Branch {branch_id: 2})
CREATE (h)-[:SUBMITTED]->(r:BloodRequest {request_id: 6005, request_date: date('2025-02-15'), blood_group_needed: 'AB+', quantity_requested: 300, urgency_level: 'Low', status: 'Rejected'}), (b)-[:RECEIVED]->(r);

// ---- Issuance as a relationship property (ISSUED_TO) ----
MATCH (u:BloodUnit {unit_id: 5001}), (r:BloodRequest {request_id: 6001}) CREATE (u)-[:ISSUED_TO {issue_date: date('2025-03-18')}]->(r);
MATCH (u:BloodUnit {unit_id: 5002}), (r:BloodRequest {request_id: 6002}) CREATE (u)-[:ISSUED_TO {issue_date: date('2025-01-20')}]->(r);
MATCH (u:BloodUnit {unit_id: 5004}), (r:BloodRequest {request_id: 6003}) CREATE (u)-[:ISSUED_TO {issue_date: date('2025-03-22')}]->(r);

// ---- Sanity check: node count per label ----
MATCH (n) RETURN labels(n)[0] AS label, count(*) AS node_count ORDER BY label;

-- ============================================================
-- Blood Bank Management System | Oracle SQL
-- 02_sample_data.sql : fictional sample data
-- Inserted in the same dependency order as table creation.
-- Screening 3008 is deliberately marked ineligible so that donor
-- 1008 has no donation, demonstrating the optional
-- Screening-Donation relationship.
-- ============================================================

INSERT INTO BRANCH VALUES (1, 'Chennai Central Blood Bank', 'Chennai', 'Tamil Nadu', '12 Anna Salai', '9840012345', 'chennai.central@bloodbank.org', 'TN-BB-001');
INSERT INTO BRANCH VALUES (2, 'Coimbatore Blood Bank', 'Coimbatore', 'Tamil Nadu', '45 RS Puram', '9840023456', 'coimbatore@bloodbank.org', 'TN-BB-002');
INSERT INTO BRANCH VALUES (3, 'Madurai Blood Bank', 'Madurai', 'Tamil Nadu', '78 KK Nagar', '9840034567', 'madurai@bloodbank.org', 'TN-BB-003');

INSERT INTO HOSPITAL VALUES (101, 'Apollo General Hospital', 'Chennai', '21 Greams Road', '9845011111', 'contact@apollochennai.org', 'HOSP-REG-101');
INSERT INTO HOSPITAL VALUES (102, 'Kovai Medical Center', 'Coimbatore', '99 Avinashi Road', '9845022222', 'contact@kmc.org', 'HOSP-REG-102');
INSERT INTO HOSPITAL VALUES (103, 'Meenakshi Mission Hospital', 'Madurai', '5 Lake Area', '9845033333', 'contact@meenakshimission.org', 'HOSP-REG-103');

INSERT INTO DONOR VALUES (1001, 'Rishabh Jha', DATE '1995-03-14', 'Male', 'O+', '9900011111', 'rishabh@email.com', '10 Adyar', DATE '2025-01-10', 1);
INSERT INTO DONOR VALUES (1002, 'Divya Shree', DATE '1998-07-22', 'Female', 'A+', '9900022222', 'divya.s@email.com', '22 T Nagar', DATE '2025-01-12', 1);
INSERT INTO DONOR VALUES (1003, 'Rahul Menon', DATE '1992-11-05', 'Male', 'B+', '9900033333', 'rahul.m@email.com', '5 Velachery', DATE '2025-01-15', 1);
INSERT INTO DONOR VALUES (1004, 'Priya Raman', DATE '2000-02-18', 'Female', 'O-', '9900044444', 'priya.r@email.com', '9 RS Puram', DATE '2025-02-01', 2);
INSERT INTO DONOR VALUES (1005, 'Suresh Babu', DATE '1988-09-30', 'Male', 'AB+', '9900055555', 'suresh.b@email.com', '14 Peelamedu', DATE '2025-02-03', 2);
INSERT INTO DONOR VALUES (1006, 'Kavya Lakshmi', DATE '1996-05-12', 'Female', 'A-', '9900066666', 'kavya.l@email.com', '3 KK Nagar', DATE '2025-02-20', 3);
INSERT INTO DONOR VALUES (1007, 'Vignesh Iyer', DATE '1994-12-25', 'Male', 'B-', '9900077777', 'vignesh.i@email.com', '17 Anna Nagar', DATE '2025-02-22', 3);
INSERT INTO DONOR VALUES (1008, 'Meera Nair', DATE '1999-04-08', 'Female', 'O+', '9900088888', 'meera.n@email.com', '8 Adyar', DATE '2025-03-01', 1);

INSERT INTO DONATION_CAMP VALUES (201, 'Anna University Camp', 'Anna University Campus, Chennai', DATE '2025-03-15', 'NSS Unit', 1);
INSERT INTO DONATION_CAMP VALUES (202, 'PSG Tech Camp', 'PSG College, Coimbatore', DATE '2025-03-20', 'Rotary Club', 2);

INSERT INTO ELIGIBILITY_SCREENING VALUES (3001, 1001, DATE '2025-03-15', 14.5, '120/80', 72.5, 36.8, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3002, 1002, DATE '2025-01-12', 13.8, '118/76', 58.0, 36.7, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3003, 1003, DATE '2025-01-15', 15.1, '122/82', 80.2, 37.0, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3004, 1004, DATE '2025-03-20', 13.5, '110/70', 55.5, 36.6, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3005, 1005, DATE '2025-02-05', 14.9, '124/84', 78.0, 36.9, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3006, 1006, DATE '2025-02-22', 14.0, '116/74', 60.0, 36.8, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3007, 1007, DATE '2025-02-24', 15.3, '128/86', 75.0, 37.1, 'Y', 'Fit to donate');
INSERT INTO ELIGIBILITY_SCREENING VALUES (3008, 1008, DATE '2025-03-02', 10.8, '100/64', 48.0, 36.5, 'N', 'Low hemoglobin, deferred');

INSERT INTO DONATION VALUES (4001, 3001, 1, 201, DATE '2025-03-15', 350);
INSERT INTO DONATION VALUES (4002, 3002, 1, NULL, DATE '2025-01-12', 350);
INSERT INTO DONATION VALUES (4003, 3003, 1, NULL, DATE '2025-01-15', 450);
INSERT INTO DONATION VALUES (4004, 3004, 2, 202, DATE '2025-03-20', 350);
INSERT INTO DONATION VALUES (4005, 3005, 2, NULL, DATE '2025-02-05', 450);
INSERT INTO DONATION VALUES (4006, 3006, 3, NULL, DATE '2025-02-22', 350);
INSERT INTO DONATION VALUES (4007, 3007, 3, NULL, DATE '2025-02-24', 350);

INSERT INTO BLOOD_UNIT VALUES (5001, 4001, 'O+', 'Whole Blood', DATE '2025-03-15', DATE '2025-04-26', 'Issued', 1);
INSERT INTO BLOOD_UNIT VALUES (5002, 4002, 'A+', 'Whole Blood', DATE '2025-01-12', DATE '2025-02-23', 'Issued', 1);
INSERT INTO BLOOD_UNIT VALUES (5003, 4003, 'B+', 'Plasma', DATE '2025-01-15', DATE '2026-01-15', 'Available', 1);
INSERT INTO BLOOD_UNIT VALUES (5004, 4004, 'O-', 'Whole Blood', DATE '2025-03-20', DATE '2025-05-01', 'Issued', 2);
INSERT INTO BLOOD_UNIT VALUES (5005, 4005, 'AB+', 'Platelets', DATE '2025-02-05', DATE '2025-02-10', 'Expired', 2);
INSERT INTO BLOOD_UNIT VALUES (5006, 4006, 'A-', 'Whole Blood', DATE '2025-02-22', DATE '2025-04-05', 'Available', 3);
INSERT INTO BLOOD_UNIT VALUES (5007, 4007, 'B-', 'Whole Blood', DATE '2025-02-24', DATE '2025-04-07', 'Reserved', 3);

INSERT INTO BLOOD_REQUEST VALUES (6001, 101, 1, DATE '2025-03-18', 'O+', 350, 'Critical', 'Fulfilled');
INSERT INTO BLOOD_REQUEST VALUES (6002, 101, 1, DATE '2025-01-20', 'A+', 350, 'High', 'Fulfilled');
INSERT INTO BLOOD_REQUEST VALUES (6003, 102, 2, DATE '2025-03-22', 'O-', 350, 'Critical', 'Fulfilled');
INSERT INTO BLOOD_REQUEST VALUES (6004, 103, 3, DATE '2025-02-26', 'A-', 350, 'Medium', 'Pending');
INSERT INTO BLOOD_REQUEST VALUES (6005, 102, 2, DATE '2025-02-15', 'AB+', 300, 'Low', 'Rejected');

INSERT INTO ISSUANCE VALUES (7001, 6001, 5001, DATE '2025-03-18');
INSERT INTO ISSUANCE VALUES (7002, 6002, 5002, DATE '2025-01-20');
INSERT INTO ISSUANCE VALUES (7003, 6003, 5004, DATE '2025-03-22');

COMMIT;

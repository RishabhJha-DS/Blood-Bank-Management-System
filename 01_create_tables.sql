-- ============================================================
-- Blood Bank Management System | Oracle SQL
-- 01_create_tables.sql : DDL for the nine BCNF relations
-- Tables are created in dependency order so that every
-- foreign key resolves against a table that already exists.
-- ============================================================

CREATE TABLE BRANCH (
    branch_id       NUMBER(6)     PRIMARY KEY,
    branch_name     VARCHAR2(100) NOT NULL,
    city            VARCHAR2(50)  NOT NULL,
    state           VARCHAR2(50),
    address         VARCHAR2(200),
    contact_number  VARCHAR2(15),
    email           VARCHAR2(100),
    license_number  VARCHAR2(50)  UNIQUE
);

CREATE TABLE HOSPITAL (
    hospital_id         NUMBER(6)     PRIMARY KEY,
    hospital_name       VARCHAR2(100) NOT NULL,
    city                VARCHAR2(50),
    address             VARCHAR2(200),
    contact_number      VARCHAR2(15),
    email               VARCHAR2(100),
    registration_number VARCHAR2(50)  UNIQUE
);

CREATE TABLE DONOR (
    donor_id             NUMBER(8)     PRIMARY KEY,
    name                 VARCHAR2(100) NOT NULL,
    dob                  DATE,
    gender               VARCHAR2(10)  CHECK (gender IN ('Male','Female','Other')),
    blood_group          VARCHAR2(5)   CHECK (blood_group IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    phone                VARCHAR2(15),
    email                VARCHAR2(100),
    address              VARCHAR2(200),
    registration_date    DATE DEFAULT SYSDATE,
    registered_branch_id NUMBER(6)     NOT NULL,
    CONSTRAINT fk_donor_branch FOREIGN KEY (registered_branch_id)
        REFERENCES BRANCH(branch_id)
);

CREATE TABLE DONATION_CAMP (
    camp_id        NUMBER(6)     PRIMARY KEY,
    camp_name      VARCHAR2(100) NOT NULL,
    location       VARCHAR2(200),
    camp_date      DATE,
    organizer_name VARCHAR2(100),
    branch_id      NUMBER(6)     NOT NULL,
    CONSTRAINT fk_camp_branch FOREIGN KEY (branch_id)
        REFERENCES BRANCH(branch_id)
);

CREATE TABLE ELIGIBILITY_SCREENING (
    screening_id   NUMBER(8)     PRIMARY KEY,
    donor_id       NUMBER(8)     NOT NULL,
    screening_date DATE          DEFAULT SYSDATE,
    hemoglobin     NUMBER(4,1),
    blood_pressure VARCHAR2(20),
    weight         NUMBER(5,2),
    temperature    NUMBER(4,1),
    is_eligible    CHAR(1)       CHECK (is_eligible IN ('Y','N')),
    remarks        VARCHAR2(200),
    CONSTRAINT fk_screening_donor FOREIGN KEY (donor_id)
        REFERENCES DONOR(donor_id)
);

CREATE TABLE DONATION (
    donation_id   NUMBER(8)    PRIMARY KEY,
    screening_id  NUMBER(8)    NOT NULL UNIQUE,
    branch_id     NUMBER(6)    NOT NULL,
    camp_id       NUMBER(6),
    donation_date DATE         DEFAULT SYSDATE,
    quantity_ml   NUMBER(6,2),
    CONSTRAINT fk_donation_screening FOREIGN KEY (screening_id)
        REFERENCES ELIGIBILITY_SCREENING(screening_id),
    CONSTRAINT fk_donation_branch FOREIGN KEY (branch_id)
        REFERENCES BRANCH(branch_id),
    CONSTRAINT fk_donation_camp FOREIGN KEY (camp_id)
        REFERENCES DONATION_CAMP(camp_id)
);

CREATE TABLE BLOOD_UNIT (
    unit_id           NUMBER(8)    PRIMARY KEY,
    donation_id       NUMBER(8)    NOT NULL UNIQUE,
    blood_group       VARCHAR2(5)  CHECK (blood_group IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    component_type    VARCHAR2(30) CHECK (component_type IN ('Whole Blood','Plasma','Platelets','RBC')),
    collection_date   DATE,
    expiry_date       DATE,
    status            VARCHAR2(20) CHECK (status IN ('Available','Reserved','Issued','Expired','Discarded')),
    storage_branch_id NUMBER(6)    NOT NULL,
    CONSTRAINT fk_unit_donation FOREIGN KEY (donation_id)
        REFERENCES DONATION(donation_id),
    CONSTRAINT fk_unit_branch FOREIGN KEY (storage_branch_id)
        REFERENCES BRANCH(branch_id)
);

CREATE TABLE BLOOD_REQUEST (
    request_id         NUMBER(8)    PRIMARY KEY,
    hospital_id        NUMBER(6)    NOT NULL,
    branch_id          NUMBER(6)    NOT NULL,
    request_date       DATE         DEFAULT SYSDATE,
    blood_group_needed VARCHAR2(5)  CHECK (blood_group_needed IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    quantity_requested NUMBER(6,2),
    urgency_level      VARCHAR2(20) CHECK (urgency_level IN ('Low','Medium','High','Critical')),
    status             VARCHAR2(20) CHECK (status IN ('Pending','Approved','Fulfilled','Rejected')),
    CONSTRAINT fk_request_hospital FOREIGN KEY (hospital_id)
        REFERENCES HOSPITAL(hospital_id),
    CONSTRAINT fk_request_branch FOREIGN KEY (branch_id)
        REFERENCES BRANCH(branch_id)
);

CREATE TABLE ISSUANCE (
    issuance_id NUMBER(8) PRIMARY KEY,
    request_id  NUMBER(8) NOT NULL,
    unit_id     NUMBER(8) NOT NULL UNIQUE,
    issue_date  DATE      DEFAULT SYSDATE,
    CONSTRAINT fk_issuance_request FOREIGN KEY (request_id)
        REFERENCES BLOOD_REQUEST(request_id),
    CONSTRAINT fk_issuance_unit FOREIGN KEY (unit_id)
        REFERENCES BLOOD_UNIT(unit_id)
);

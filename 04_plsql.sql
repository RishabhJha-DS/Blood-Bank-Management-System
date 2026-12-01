-- ============================================================
-- Blood Bank Management System | Oracle PL/SQL
-- 04_plsql.sql : variables, control structures, cursor loop,
--                procedure and function
-- Run SET SERVEROUTPUT ON once per session so that
-- DBMS_OUTPUT.PUT_LINE messages are visible.
-- ============================================================
SET SERVEROUTPUT ON

-- 11.1 Variables + IF-ELSIF-ELSE
-- Checks current O+ stock at Branch 1 and prints a stock-level message.
DECLARE
    v_branch_id   BRANCH.branch_id%TYPE := 1;
    v_blood_group BLOOD_UNIT.blood_group%TYPE := 'O+';
    v_unit_count  NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_unit_count
    FROM BLOOD_UNIT
    WHERE storage_branch_id = v_branch_id
      AND blood_group = v_blood_group
      AND status = 'Available';

    IF v_unit_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Branch ' || v_branch_id || ': OUT OF STOCK for ' || v_blood_group);
    ELSIF v_unit_count < 3 THEN
        DBMS_OUTPUT.PUT_LINE('Branch ' || v_branch_id || ': LOW STOCK for ' || v_blood_group || ' (' || v_unit_count || ' units)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Branch ' || v_branch_id || ': STOCK OK for ' || v_blood_group || ' (' || v_unit_count || ' units)');
    END IF;
END;
/

-- 11.2 Cursor FOR LOOP
-- Walks through every blood unit and flags ones expiring within 30 days, or already expired.
DECLARE
    v_days_left NUMBER;
BEGIN
    FOR unit_rec IN (SELECT unit_id, blood_group, expiry_date, status FROM BLOOD_UNIT) LOOP
        v_days_left := unit_rec.expiry_date - TRUNC(SYSDATE);

        IF unit_rec.status = 'Expired' THEN
            DBMS_OUTPUT.PUT_LINE('Unit ' || unit_rec.unit_id || ' (' || unit_rec.blood_group || '): already EXPIRED');
        ELSIF v_days_left <= 30 THEN
            DBMS_OUTPUT.PUT_LINE('Unit ' || unit_rec.unit_id || ' (' || unit_rec.blood_group || '): expiring soon, ' || v_days_left || ' days left');
        END IF;
    END LOOP;
END;
/

-- 11.3 Procedure: issue_blood_unit
-- Issues a specific available unit against a specific request: checks the unit is
-- Available, inserts the Issuance row, updates the unit's status to Issued and the
-- request's status to Fulfilled. Demonstrates parameters, exception handling and DML.
CREATE OR REPLACE PROCEDURE issue_blood_unit (
    p_issuance_id IN NUMBER,
    p_request_id  IN NUMBER,
    p_unit_id     IN NUMBER
) AS
    v_status BLOOD_UNIT.status%TYPE;
BEGIN
    SELECT status INTO v_status FROM BLOOD_UNIT WHERE unit_id = p_unit_id;

    IF v_status != 'Available' THEN
        DBMS_OUTPUT.PUT_LINE('Cannot issue unit ' || p_unit_id || ' -- current status is ' || v_status);
        RETURN;
    END IF;

    INSERT INTO ISSUANCE (issuance_id, request_id, unit_id, issue_date)
    VALUES (p_issuance_id, p_request_id, p_unit_id, SYSDATE);

    UPDATE BLOOD_UNIT SET status = 'Issued' WHERE unit_id = p_unit_id;
    UPDATE BLOOD_REQUEST SET status = 'Fulfilled' WHERE request_id = p_request_id;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Unit ' || p_unit_id || ' issued against request ' || p_request_id || '.');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Unit ' || p_unit_id || ' does not exist.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error issuing unit: ' || SQLERRM);
        ROLLBACK;
END issue_blood_unit;
/

-- 11.4 Calling issue_blood_unit
-- Unit 5003 is Available in the sample data, so this issues it against request 6004.
-- NOTE: this changes the data (unit 5003 becomes Issued, request 6004 becomes Fulfilled).
BEGIN
    issue_blood_unit(7004, 6004, 5003);
END;
/

-- 11.5 Function: available_units
-- Returns the count of Available units of a given blood group at a given branch.
CREATE OR REPLACE FUNCTION available_units (
    p_branch_id   IN NUMBER,
    p_blood_group IN VARCHAR2
) RETURN NUMBER AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM BLOOD_UNIT
    WHERE storage_branch_id = p_branch_id
      AND blood_group = p_blood_group
      AND status = 'Available';

    RETURN v_count;
END available_units;
/

-- 11.6 Calling available_units
-- Once as a plain call, and once directly inside a SELECT over all branches.
BEGIN
    DBMS_OUTPUT.PUT_LINE('Available B+ units at Branch 1: ' || available_units(1, 'B+'));
END;
/

SELECT branch_name,
       available_units(branch_id, 'O+') AS o_pos_available,
       available_units(branch_id, 'A-') AS a_neg_available
FROM BRANCH
ORDER BY branch_name;

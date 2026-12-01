// ============================================================
// Blood Bank Management System | Neo4j (Cypher)
// 03_crud.cypher : Create, Read, Update, Delete
// NOTE: these statements change the data. In the original
// report they were run before the queries in 04_queries.cypher,
// so donor 1009 exists and request 6005 is removed in those results.
// ============================================================

// 18.1 Create: register a new donor and link them to a branch in one statement
MATCH (b:Branch {branch_id: 1})
CREATE (:Donor {donor_id: 1009, name: 'Ananya Krishnan', dob: date('1997-06-20'),
  gender: 'Female', blood_group: 'B+', phone: '9900099999', email: 'ananya.k@email.com',
  address: '4 Nungambakkam', registration_date: date('2025-04-01')})-[:REGISTERED_AT]->(b);

// 18.2 Read: every O+ donor and the branch they registered at
MATCH (d:Donor {blood_group: 'O+'})-[:REGISTERED_AT]->(b:Branch)
RETURN d.donor_id, d.name, d.blood_group, b.branch_name;

// 18.3 Update: reserve blood unit 5003
MATCH (u:BloodUnit {unit_id: 5003})
SET u.status = 'Reserved'
RETURN u.unit_id, u.status;

// 18.4 Delete: remove the rejected request (6005) entirely
// DETACH DELETE removes the node's relationships first, then the node itself.
MATCH (r:BloodRequest {request_id: 6005})
DETACH DELETE r;

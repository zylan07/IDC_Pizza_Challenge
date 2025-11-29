Use murder_mystery;

SELECT
    room,
    description,
    found_time
FROM evidence
WHERE room = 'CEO Office'
ORDER BY found_time DESC;

SELECT
    e.employee_id,
    e.name,
    kl.entry_time
FROM keycard_logs kl
JOIN employees e ON kl.employee_id = e.employee_id
WHERE kl.room = 'CEO Office'
  AND kl.entry_time BETWEEN '2025-10-15 20:30:00' AND '2025-10-15 21:30:00';
  
  SELECT
    e.name,
    a.claimed_location,
    a.claim_time AS alibi_time,
    kl.room AS actual_location_at_2050
FROM alibis a
JOIN employees e ON a.employee_id = e.employee_id
LEFT JOIN keycard_logs kl ON a.employee_id = kl.employee_id
  AND kl.entry_time = '2025-10-15 20:50:00'
WHERE e.employee_id = 4;

SELECT
    c.call_time,
    c.duration_sec,
    e_other.name AS other_party,
    CASE WHEN c.caller_id = 4 THEN 'Caller' ELSE 'Receiver' END AS suspect_role
FROM calls c
JOIN employees e_other ON (CASE WHEN c.caller_id = 4 THEN c.receiver_id ELSE c.caller_id END) = e_other.employee_id
WHERE (c.caller_id = 4 OR c.receiver_id = 4)
  AND c.call_time BETWEEN '2025-10-15 20:50:00' AND '2025-10-15 21:00:00';
  
  SELECT
    e.name AS suspect_name,
    e.role AS suspect_role,
    ev.description AS evidence_found
FROM employees e
CROSS JOIN evidence ev
WHERE e.employee_id = 4
  AND ev.room = 'CEO Office';
  
  SELECT
    e.name AS killer,
    e.role AS role,
    'Entered at ' || kl.entry_time || ' and filed a false alibi.' AS key_action
FROM employees e
JOIN keycard_logs kl ON e.employee_id = kl.employee_id
WHERE e.employee_id = 4
  AND kl.room = 'CEO Office'
LIMIT 1;

SELECT
    name AS killer
FROM employees
WHERE employee_id = 4;
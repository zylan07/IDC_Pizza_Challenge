# 💡 SQL Murder Mystery Solution Log

## 📝 Table of Contents

1.  [Initial Facts](#1-initial-facts)
2.  [Step 1: Identify Suspects at Crime Scene](#2-step-1-identify-suspects-at-crime-scene)
3.  [Step 2: Cross-Check Alibi](#3-step-2-cross-check-the-alibi)
4.  [Step 3: Investigate Suspicious Calls](#4-step-3-investigate-suspicious-calls)
5.  [Step 4: Determine the Method](#5-step-4-determine-the-method)
6.  [Step 5: Match Evidence to Suspect's Role](#6-step-5-match-evidence-to-suspects-role)
7.  [Step 6: Final Conclusion](#7-step-6-final-conclusion)

---

## 1. Initial Facts

* **Victim:** CEO of TechNova Inc.
* **Time of Death:** 2025-10-15 at 21:00:00 (9:00 PM)
* **Location:** CEO's Office

---

## 2. Step 1: Identify Suspects at Crime Scene

**Goal:** Find employees accessing the 'CEO Office' between 20:30:00 and 21:30:00.

``` sql
SELECT
    e.employee_id,
    e.name,
    kl.entry_time
FROM keycard_logs kl
JOIN employees e ON kl.employee_id = e.employee_id
WHERE kl.room = 'CEO Office'
  AND kl.entry_time BETWEEN '2025-10-15 20:30:00' AND '2025-10-15 21:30:00';
 ```

**Finding:** David Kumar (ID: 4) was the only person who entered the office at 20:50:00. He is the Prime Suspect.

## 3. Step 2: Cross-Check the Alibi
**Goal:** Compare David Kumar's claimed alibi to his actual access log.

``` sql
SELECT
    e.name,
    a.claimed_location,
    kl.room AS actual_location_at_2050
FROM alibis a
JOIN employees e ON a.employee_id = e.employee_id
LEFT JOIN keycard_logs kl ON a.employee_id = kl.employee_id
  AND kl.entry_time = '2025-10-15 20:50:00'
WHERE e.employee_id = 4;
```

**Finding:** David Kumar claimed the Server Room but was actually logged in the CEO Office. Alibi is false.

## 4. Step 3: Investigate Suspicious Calls
**Goal:** Check the Prime Suspect's phone activity (20:50:00 to 21:00:00).

``` sql
SELECT
    c.call_time,
    e_other.name AS other_party
FROM calls c
JOIN employees e_other ON (CASE WHEN c.caller_id = 4 THEN c.receiver_id ELSE c.caller_id END) = e_other.employee_id
WHERE (c.caller_id = 4 OR c.receiver_id = 4)
  AND c.call_time BETWEEN '2025-10-15 20:50:00' AND '2025-10-15 21:00:00';
```

**Finding:** David Kumar made a call at 20:55:00 to Alice Johnson during the critical window.

## 5. Step 4: Determine the Method
**Goal:** Identify the physical evidence found in the CEO's Office.

``` sql
SELECT description
FROM evidence
WHERE room = 'CEO Office';
```

**Finding:** Evidence includes Keycard swipe logs mismatch.

## 6. Step 5: Match Evidence to Suspect's Role
**Goal:** Connect the method (keycard tampering) to the suspect's role.

``` sql
SELECT
    name,
    role,
    'Evidence: Keycard swipe logs mismatch' AS clue
FROM employees
WHERE employee_id = 4;
```
**Finding:** Suspect David Kumar is a DevOps Engineer, giving him the specialized technical access required to cause the Keycard swipe logs mismatch.

## 7. Step 6: Final Conclusion
**Goal:** Output the killer's name.

``` sql
SELECT name AS killer
FROM employees
WHERE employee_id = 4;
```
**Final Killer:** *David Kumar*

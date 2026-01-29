-- 1. Attendence for each lok sabha session

select lok_sabha,sum(present_count)
from loksabha_session_dates
group by lok_sabha
order by lok_sabha desc;


-- 2. Overall attendence so far 

	select sum(present_count) as overall_attendance
	from loksabha_session_dates


-- 3. Who are the members who are exempt from siginig the register

CREATE TABLE modf_attendance_list AS
WITH attendance_list AS (
    SELECT 
        lok_sabha,
        session,
        dateOfAttendance,
        mpsno,
        division,
        member_name,
        attendance_status,

        CASE 
            WHEN attendance_status = 'NS'  THEN 'Member did not sign'
            WHEN attendance_status = 'NS@' THEN 'Member present but forgot to sign'
            WHEN attendance_status = 'NR'  THEN 'Not Required'
            WHEN attendance_status = 'S#'  THEN 'Signed both Register & Mobile'
            WHEN attendance_status = 'S*'  THEN 'Signed through Mobile'
            WHEN attendance_status = 'S'   THEN 'Member signed'
        END AS attendanceCtg,

        CASE 
            WHEN attendance_status IN ('NS@', 'S#', 'S*', 'S') THEN TRUE
            WHEN attendance_status IN ('NS', 'NR') THEN FALSE
        END AS isPresent

    FROM member_attendance_final
)

SELECT *
FROM attendance_list;


select member_name from modf_attendance_list
where attendance_status = 'NR' ;

-- 4. Which Party has the highest attendence % ?

SELECT 
    m.party_short_name,
    COUNT(*) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.party_short_name
ORDER BY present_total_count DESC
LIMIT 1;



-- 5. Top 5 and bottom 5 MPs from each party
-- TOP 5

SELECT 
    m.first_name,m.last_name,
    COUNT(ispresent) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.first_name,m.last_name
ORDER BY present_total_count desc
limit 5 ; 

--Bottom 5
SELECT 
    m.first_name,m.last_name,
    COUNT(ispresent) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.first_name,m.last_name
ORDER BY present_total_count,first_name asc
limit 5 ; 

-- 6. Find Most Mp's belong to which Profession
select profession , count(*) as total_count
from all_members_data
group by profession 
order by total_count desc
offset 1 
limit 10 ;


-- 7. Which profession has the highest attendence % ?
SELECT 
    m.profession,
    COUNT(*) * 100.0 / (
        SELECT COUNT(*)
        FROM modf_attendance_list
        WHERE ispresent = TRUE
    ) AS present_total_count_per
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.profession
ORDER BY present_total_count_per DESC
LIMIT 5;

-- 8. Profession with the most and least share in MPs
--Most share 
select profession , count(*) as total_count
from all_members_data
group by profession 
order by total_count desc
offset 1 
limit 10 ;

--Least share 
select profession , count(*) as total_count
from all_members_data
group by profession 
order by total_count asc
limit 5 ;


-- 9. Which state has the highest attendence record ?

SELECT 
    m.state_name,
    COUNT(*) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.state_name
ORDER BY present_total_count desc
limit 1 ;


-- 10. Which State has the lowest ?
SELECT 
    m.state_name,
    COUNT(*) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.state_name
ORDER BY present_total_count asc
limit 1 ;


-- 11. Who attend parliament more Male or Female MP ? 

SELECT 
    m.gender,
    COUNT(*) AS present_total_count
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE a.ispresent = TRUE
GROUP BY m.gender
ORDER BY present_total_count asc


-- 12. Which Party has the Highest % of Female MPs ?
SELECT 
    m.gender,
    COUNT(*)* 100/(
					select count(*) from modf_attendance_list
					where ispresent=True
					      )as present_total_count
FROM modf_attendance_list a 
join all_members_data m 
on a.mpsno = m.mpsno
where a.ispresent =True
group by m.gender
order by present_total_count desc;



-- 13. Young vs Old MP attendnce records?
--- we have taken a assumption that age below 30 is young and above that it's old 
SELECT 
    m.first_name,
    m.last_name,
    m.age
FROM modf_attendance_list a
JOIN all_members_data m 
    ON a.mpsno = m.mpsno
WHERE m.age <= 30
  AND a.ispresent = TRUE
GROUP BY m.first_name, m.last_name, m.age
ORDER BY m.age ASC;

---older MP's 
SELECT 
    m.first_name,
    m.last_name,
    m.age
FROM modf_attendance_list a
JOIN all_members_data m 
    ON a.mpsno = m.mpsno
WHERE m.age > 30
  AND a.ispresent = TRUE
GROUP BY m.first_name, m.last_name, m.age
ORDER BY m.age desc;

-- Grouping on the basis of Age category

SELECT
    CASE 
        WHEN age <= 30 THEN 'Young_MP'
        ELSE 'Old_MP'
    END AS age_category,
    COUNT(*) AS total_mps
FROM all_members_data
GROUP BY age_category
ORDER BY total_mps;



-- 14. What is the Avg age of our current MPs?
select status from all_members_data;

select ROUND(avg(age::int),2) as avg_age_current_members
from all_members_data
where status = 'Sitting'
;

-- 15. How does the attendece trend look like for MPs who have had multiple terms ? Does it go up or Down ?
SELECT
    m.no_of_terms,
    COUNT(*) FILTER (WHERE a.ispresent = TRUE) * 100.0 / COUNT(*) 
        AS attendance_percentage
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE m.no_of_terms > 1
GROUP BY m.no_of_terms
ORDER BY m.no_of_terms;


-- 16. What % of MPs in each LS have more than 1 term ? Has it increased or decreased ?
SELECT
    a.lok_sabha,
    COUNT(DISTINCT m.mpsno) FILTER (WHERE m.no_of_terms > 1) * 100.0
        / COUNT(DISTINCT m.mpsno) AS multi_term_mps
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
GROUP BY a.lok_sabha
ORDER BY a.lok_sabha;

--It has decreased


-- 17. What is the % of bachelor MPs ?

SELECT
    COUNT(*) FILTER (WHERE marital_status = 'Unmarried') * 100.0
        / COUNT(*) AS bachelor_mps
FROM all_members_data;

-- 18. Bachelor vs married MP attendence

SELECT
    m.marital_status,
    COUNT(*) FILTER (WHERE a.ispresent = TRUE) * 100.0
        / COUNT(*) AS attendance_pct
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
WHERE m.marital_status IN ('Unmarried', 'Married')
GROUP BY m.marital_status
ORDER BY attendance_pct DESC;


-- 19. Look at % of digital use across each segment mentioned above.

-- BY AGE GROUP

SELECT
    CASE
        WHEN age <= 30 THEN 'Young'
        WHEN age BETWEEN 31 AND 50 THEN 'Mid'
        ELSE 'Senior'
    END AS age_group,
    COUNT(*) FILTER (WHERE email IS NOT NULL) * 100.0
        / COUNT(*) AS digital_usage_pct
FROM all_members_data
GROUP BY age_group
order by age_group ;



-- 20. MPs who actually qualify for next election (more than 75%)


SELECT
    m.mpsno,
    m.first_name,
    m.last_name,
    COUNT(*) FILTER (WHERE a.ispresent = TRUE) * 100.0
        / COUNT(*) AS attendance_list_per
FROM modf_attendance_list a
JOIN all_members_data m
    ON a.mpsno = m.mpsno
GROUP BY m.mpsno, m.first_name, m.last_name
HAVING COUNT(*) FILTER (WHERE a.ispresent = TRUE) * 100.0
           / COUNT(*) > 75
ORDER by attendance_list_per desc;

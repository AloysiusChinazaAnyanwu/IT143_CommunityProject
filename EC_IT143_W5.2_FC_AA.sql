/* ============================================
   Community: My FC
   Author: Aloysius Anyanwu 
   Deliverable: Week 5.2
   ============================================ */

-- Q1. How many total members are in the FC community?
SELECT COUNT(*) AS TotalMembers
FROM tbl_TotalMembers;

-- Q2. Which FC members joined in 2025?
SELECT MemberID, FirstName, LastName, JoinDate
FROM FC
WHERE YEAR(JoinDate) = 2025;

-- Q3. What is the total number of active fans in the FC community?
SELECT COUNT(*) AS TotalActiveFans
FROM tbl_TotalFans
WHERE Status = 'Active';

-- Q4. What are the top 5 longest-serving FC members, ordered by join date?
SELECT TOP 5 MemberID, FirstName, LastName, JoinDate
FROM FC
ORDER BY JoinDate ASC;

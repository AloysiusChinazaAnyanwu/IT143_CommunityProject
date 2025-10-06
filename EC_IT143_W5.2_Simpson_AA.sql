/* ============================================
   Community: Simpsons
   Author: Aloysius Anyanwu 
   Deliverable: Week 5.2
   ============================================ */

-- Q1. How many total members are in the Simpson community?
SELECT COUNT(*) AS TotalMembers
FROM tbl_TotalMembers;

-- Q2. Which Simpson members joined after January 1, 2025?
SELECT MemberID, FirstName, LastName, JoinDate
FROM Simpson
WHERE JoinDate > '2025-01-01';

-- Q3. What is the earliest join date in the Simpson community?
SELECT MIN(JoinDate) AS EarliestJoinDate
FROM Simpson;

-- Q4. What are the total number of male and female members in the Simpson community?
SELECT Gender, COUNT(*) AS TotalMembers
FROM Simpson
GROUP BY Gender;

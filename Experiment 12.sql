-- LAB 01
USE library_lab;

INSERT INTO members (member_id, member_name, email, join_date, phone)
VALUES (11, 'Alice Johnson', 'alice@example.com', '2026-09-01 10:00:00', '555-0101');

INSERT INTO members (member_id, member_name, email, join_date, phone)
VALUES
(12, 'Bob Smith', 'bob@example.com', '2026-09-02 11:00:00', '555-0102'),
(13, 'Charlie Brown', 'charlie@example.com', '2026-09-03 12:00:00', NULL),
(14, 'Diana Prince', 'diana@example.com', '2026-09-05 14:00:00', '555-0104');

INSERT INTO books (book_id, title, isbn, price, stock)
VALUES (101, 'SQL Fundamentals', 'ISBN-101', 45, 10);

INSERT INTO books (book_id, title, isbn, price, stock)
VALUES
(102, 'Database Systems', 'ISBN-102', 65, 5),
(103, 'Advanced SQL', 'ISBN-103', 50, 0),
(104, 'Python Basics', 'ISBN-104', 35, 15),
(105, 'Clean Code', 'ISBN-105', 40, 5);

INSERT INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date)
VALUES (2001, 11, 101, '2026-10-01', '2026-10-15', NULL);

INSERT INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date)
VALUES
(2002, 11, 102, '2026-10-02', '2026-10-16', NULL),
(2003, 12, 103, '2026-10-03', '2026-10-17', NULL),
(2004, 14, 101, '2026-10-04', '2026-10-18', NULL);

SELECT * FROM members;
SELECT * FROM books;
SELECT * FROM loans;

-- LAB 02
USE library_lab;

UPDATE members SET phone = '555-9999' WHERE member_id = 11;
SELECT * FROM members WHERE member_id = 11;

UPDATE loans SET return_date = '2026-10-18 10:00:00' WHERE loan_id = 2001;
SELECT * FROM loans WHERE loan_id = 2001;

UPDATE books
SET price = CASE book_id
    WHEN 101 THEN 42
    WHEN 102 THEN 60
END
WHERE book_id IN (101, 102);
SELECT * FROM books WHERE book_id IN (101, 102);

DELETE FROM loans WHERE loan_id = 2002;
SELECT * FROM loans;

DELETE FROM loans WHERE loan_id IN (2003, 2004);
SELECT * FROM loans;

-- LAB 03
USE library_lab;

UPDATE books SET price = 55, stock = 25 WHERE book_id = 102;
SELECT * FROM books WHERE book_id = 102;

UPDATE books
SET price = price - 5
WHERE (price BETWEEN 40 AND 60 AND stock > 0) OR title LIKE '%SQL%';
SELECT * FROM books;

DELETE FROM loans
WHERE member_id IN (11, 12) AND return_date IS NULL;
SELECT * FROM loans;

SELECT book_id, title, price, stock
FROM books
WHERE stock > 0 AND price <= 50
ORDER BY price DESC;

SELECT book_id, title, price
FROM books
WHERE title LIKE '%SQL%';

SELECT member_id, member_name, join_date
FROM members
WHERE phone IS NULL;

SELECT DISTINCT price
FROM books
ORDER BY price ASC;

SELECT book_id, title, price, stock
FROM books
WHERE stock > 0
  AND price BETWEEN 40 AND 55
  AND (title LIKE '%SQL%' OR title LIKE '%Database%')
ORDER BY price DESC, book_id ASC;

SELECT member_id, member_name, join_date
FROM members
WHERE join_date BETWEEN '2026-09-01' AND '2026-09-03 23:59:59'
  AND phone IS NULL
  AND member_id IN (11, 12, 13)
ORDER BY join_date ASC, member_id ASC;

SELECT DISTINCT price
FROM books
WHERE stock > 0
  AND (price BETWEEN 30 AND 50 OR title LIKE '%Database%')
ORDER BY price DESC;

-- LAB 04
USE score_lab;

INSERT INTO scores (sid, cid, score) VALUES
(1, 103, 70.00),
(2, 103, 90.00);

SELECT * FROM scores ORDER BY cid ASC, sid ASC;

SELECT COUNT(*) AS row_count, COUNT(score) AS recorded_count
FROM scores;

SELECT SUM(score) AS total_score, AVG(score) AS avg_score,
       MIN(score) AS min_score, MAX(score) AS max_score
FROM scores;

SELECT COUNT(*) AS score_count, AVG(score) AS avg_score
FROM scores WHERE score >= 80;

SELECT cid, COUNT(*) AS row_count, COUNT(score) AS recorded_count,
       AVG(score) AS avg_score
FROM scores
GROUP BY cid
ORDER BY cid ASC;

SELECT cid, AVG(score) AS avg_score
FROM scores
GROUP BY cid
HAVING AVG(score) >= 82
ORDER BY avg_score DESC, cid ASC;

SELECT cid, COUNT(*) AS score_count, AVG(score) AS avg_score
FROM scores
WHERE score >= 80
GROUP BY cid
HAVING COUNT(*) >= 2
ORDER BY avg_score DESC, cid ASC;

SELECT c.cid, c.cname, t.tname, t.department
FROM courses AS c
INNER JOIN teachers AS t ON c.tid = t.tid
ORDER BY c.cid ASC;

SELECT sc.cid, s.sid, s.sname, sc.score
FROM scores AS sc
INNER JOIN students AS s ON sc.sid = s.sid
ORDER BY sc.cid ASC, s.sid ASC;

SELECT c.cid, c.cname, sc.sid, sc.score
FROM courses AS c
LEFT JOIN scores AS sc ON c.cid = sc.cid
ORDER BY c.cid ASC, sc.sid ASC;

SELECT c.cid, c.cname
FROM courses AS c
LEFT JOIN scores AS sc ON c.cid = sc.cid
WHERE sc.sid IS NULL
ORDER BY c.cid ASC;

SELECT c.cid, c.cname, COUNT(sc.sid) AS score_rows,
       COUNT(sc.score) AS recorded_count, AVG(sc.score) AS avg_score
FROM courses AS c
LEFT JOIN scores AS sc ON c.cid = sc.cid
GROUP BY c.cid, c.cname
ORDER BY c.cid ASC;

SELECT s.sid, s.sname, c.cid, c.cname, sc.score
FROM scores AS sc
INNER JOIN students AS s ON sc.sid = s.sid
INNER JOIN courses AS c ON sc.cid = c.cid
ORDER BY s.sid ASC, c.cid ASC;

-- LAB 05
USE score_lab;

SELECT sid FROM scores WHERE cid = 101 ORDER BY sid ASC;
SELECT sid FROM scores WHERE cid = 103 ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 101
UNION
SELECT sid FROM scores WHERE cid = 103
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 101 AND score >= 80
UNION
SELECT sid FROM scores WHERE cid = 103 AND score >= 80
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 101
UNION ALL
SELECT sid FROM scores WHERE cid = 103
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 101 AND score >= 80
UNION ALL
SELECT sid FROM scores WHERE cid = 103 AND score >= 80
ORDER BY sid ASC;

SELECT sid, score FROM scores WHERE cid = 101
UNION
SELECT sid, score FROM scores WHERE cid = 103
ORDER BY sid ASC, score ASC;

SELECT tid, tname, department
FROM teachers
WHERE NOT (department = 'Computing')
ORDER BY tid ASC;

SELECT cid, cname, credit, tid
FROM courses
WHERE NOT (credit >= 3.5 AND tid = 1)
ORDER BY cid ASC;

SELECT sid, cid, score
FROM scores
WHERE NOT (score >= 80)
ORDER BY cid ASC, sid ASC;

SELECT sid, cid, score
FROM scores
WHERE (NOT (score >= 80)) OR score IS NULL
ORDER BY cid ASC, sid ASC;

SELECT sid FROM scores WHERE cid = 101 AND NOT (score < 80)
UNION
SELECT sid FROM scores WHERE cid = 103 AND NOT (score < 80)
ORDER BY sid ASC;

-- LAB 06
USE score_lab;

INSERT INTO scores (sid, cid, score) VALUES
(2, 102, 90.00),
(3, 102, 85.00);

SELECT * FROM scores ORDER BY cid ASC, sid ASC;

SELECT sid FROM scores WHERE cid = 102 ORDER BY sid ASC;
SELECT sid FROM scores WHERE cid = 103 ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 102
INTERSECT
SELECT sid FROM scores WHERE cid = 103
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 102
EXCEPT
SELECT sid FROM scores WHERE cid = 103
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 103
EXCEPT
SELECT sid FROM scores WHERE cid = 102
ORDER BY sid ASC;

SELECT sid, score FROM scores WHERE cid = 102
INTERSECT
SELECT sid, score FROM scores WHERE cid = 103
ORDER BY sid ASC, score ASC;

SELECT s.sid, s.sname
FROM students AS s
INNER JOIN scores AS sc ON s.sid = sc.sid
GROUP BY s.sid, s.sname
HAVING COUNT(sc.score) >= 2
INTERSECT
SELECT s.sid, s.sname
FROM students AS s
INNER JOIN scores AS sc ON s.sid = sc.sid
WHERE sc.cid = 102 AND sc.score >= 80
ORDER BY sid ASC;

SELECT sid FROM scores WHERE cid = 101
EXCEPT (
    SELECT sid FROM scores WHERE cid = 103
    UNION
    SELECT sid FROM scores WHERE cid = 102 AND score >= 90
)
ORDER BY sid ASC;

-- LAB 07
USE score_lab;

SELECT sid, sname FROM students
WHERE sid IN (SELECT sid FROM scores WHERE cid = 102)
ORDER BY sid ASC;

SELECT sid, sname FROM students
WHERE sid NOT IN (SELECT sid FROM scores WHERE cid = 102)
ORDER BY sid ASC;

SELECT sid FROM scores WHERE score >= 85 ORDER BY sid ASC, cid ASC;

SELECT sid, sname FROM students
WHERE sid IN (SELECT sid FROM scores WHERE score >= 85)
ORDER BY sid ASC;

SELECT sid, sname FROM students
WHERE sid IN (SELECT sid FROM scores WHERE cid = 102)
  AND sid NOT IN (SELECT sid FROM scores WHERE cid = 103)
ORDER BY sid ASC;

SELECT sid FROM scores
GROUP BY sid
HAVING COUNT(score) >= 2
ORDER BY sid ASC;

SELECT s.sid, s.sname, sc.score
FROM students AS s
INNER JOIN scores AS sc ON s.sid = sc.sid
WHERE sc.cid = 102
  AND s.sid IN (
      SELECT sid FROM scores GROUP BY sid HAVING COUNT(score) >= 2
  )
ORDER BY s.sid ASC;

INSERT INTO scores (sid, cid, score) VALUES (1, 102, 84.00);

SELECT sid, sname FROM students
WHERE sid IN (SELECT sid FROM scores WHERE cid = 102)
ORDER BY sid ASC;

UPDATE scores SET score = 88.00 WHERE sid = 1 AND cid = 102 AND score = 84.00;

SELECT sid, sname FROM students
WHERE sid IN (SELECT sid FROM scores WHERE cid = 102 AND score >= 85)
ORDER BY sid ASC;

DELETE FROM scores WHERE sid = 1 AND cid = 102 AND score = 88.00;

SELECT sid, sname FROM students
WHERE sid NOT IN (SELECT sid FROM scores WHERE cid = 102)
ORDER BY sid ASC;

-- LAB 08
USE score_lab;

SELECT score FROM scores
WHERE cid = 101 AND score IS NOT NULL
ORDER BY score ASC;

SELECT sid, score FROM scores
WHERE cid = 102
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > SOME (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > ALL (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score < SOME (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > ALL (
      SELECT score FROM scores WHERE cid = 102 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score >= ALL (
      SELECT score FROM scores WHERE cid = 102 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT s.sid, s.sname, sc.score
FROM students AS s
INNER JOIN scores AS sc ON s.sid = sc.sid
WHERE sc.cid = 102
  AND sc.score > ALL (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY s.sid ASC;

SELECT sid, AVG(score) AS avg_score
FROM scores
GROUP BY sid
HAVING AVG(score) > ALL (
    SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
)
ORDER BY sid ASC;

INSERT INTO scores (sid, cid, score) VALUES (1, 102, 84.00);

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > SOME (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > ALL (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

UPDATE scores SET score = 88.00 WHERE sid = 1 AND cid = 102 AND score = 84.00;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > ALL (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

DELETE FROM scores WHERE sid = 1 AND cid = 102 AND score = 88.00;

SELECT sid, score FROM scores
WHERE cid = 102
  AND score > ALL (
      SELECT score FROM scores WHERE cid = 101 AND score IS NOT NULL
  )
ORDER BY sid ASC;

-- LAB 09
USE score_lab;

SELECT a.sid, a.avg_score
FROM (
    SELECT sid, AVG(score) AS avg_score
    FROM scores
    GROUP BY sid
)
WHERE a.avg_score >= 85
ORDER BY a.sid ASC;

SELECT a.sid, a.avg_score
FROM (
    SELECT sid, AVG(score) AS avg_score
    FROM scores
    GROUP BY sid
) AS a
WHERE a.avg_score >= 85
ORDER BY a.sid ASC;

SELECT MAX(AVG(score)) AS highest_avg
FROM scores
GROUP BY sid;

SELECT MAX(a.avg_score) AS highest_avg
FROM (
    SELECT sid, AVG(score) AS avg_score
    FROM scores
    GROUP BY sid
) AS a;

WITH e9_student_avg AS (
    SELECT sid, AVG(score) AS avg_score
    FROM scores
    GROUP BY sid
)
SELECT sid, avg_score
FROM e9_student_avg
WHERE avg_score >= 85
ORDER BY sid ASC;

SELECT sid, avg_score FROM e9_student_avg;

WITH e9_student_avg AS (
    SELECT sid, AVG(score) AS avg_score
    FROM scores GROUP BY sid
), top_avg AS (
    SELECT MAX(avg_score) AS highest_avg FROM e9_student_avg
)
SELECT s.sid, s.sname, a.avg_score
FROM e9_student_avg AS a
INNER JOIN top_avg AS t ON a.avg_score = t.highest_avg
INNER JOIN students AS s ON a.sid = s.sid
ORDER BY s.sid ASC;

UPDATE scores
SET score = (SELECT AVG(score) FROM scores WHERE cid = 101)
WHERE sid = 1 AND cid = 101;

WITH course_avg AS (
    SELECT cid, AVG(score) AS avg_score
    FROM scores
    GROUP BY cid
)
UPDATE scores AS sc
INNER JOIN course_avg AS a ON sc.cid = a.cid
SET sc.score = a.avg_score
WHERE sc.sid = 1 AND sc.cid = 101;

SELECT sid, cid, score FROM scores WHERE sid = 1 AND cid = 101;

UPDATE scores SET score = 82.00
WHERE sid = 1 AND cid = 101;

WITH candidate AS (
    SELECT sid FROM students WHERE sid = 1
)
INSERT INTO scores (sid, cid, score)
SELECT sid, 102, 84.00 FROM candidate;

INSERT INTO scores (sid, cid, score)
WITH candidate AS (
    SELECT sid FROM students WHERE sid = 1
)
SELECT sid, 102, 84.00
FROM candidate;

SELECT sid, cid, score FROM scores WHERE sid = 1 AND cid = 102;

INSERT INTO scores (sid, cid, score)
WITH candidate AS (
    SELECT 999 AS sid, 102 AS cid, 84.00 AS score
)
SELECT sid, cid, score FROM candidate;

DELETE FROM scores
WHERE sid = 1 AND cid = 102 AND score = 84.00;

SELECT sid, cid, score FROM scores ORDER BY cid ASC, sid ASC;

USE library_lab;

INSERT INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date)
WITH candidate AS (
    SELECT 11 AS member_id, 101 AS book_id
)
SELECT 9999, member_id, book_id, '2026-12-01', '2026-12-15', NULL
FROM candidate;

SELECT m.member_id, m.member_name, a.loan_count
FROM members m
INNER JOIN (
    SELECT member_id, COUNT(*) AS loan_count
    FROM loans
    GROUP BY member_id
) AS a ON m.member_id = a.member_id
ORDER BY m.member_id ASC;

SELECT MAX(COUNT(*)) AS max_loans
FROM loans
GROUP BY member_id;

SELECT MAX(a.loan_count) AS highest_loan_count
FROM (
    SELECT member_id, COUNT(*) AS loan_count
    FROM loans
    GROUP BY member_id
) AS a;

WITH MemberLoans AS (
    SELECT member_id, COUNT(*) AS loan_count
    FROM loans
    GROUP BY member_id
)
SELECT m.member_id, m.member_name, a.loan_count
FROM members m
INNER JOIN MemberLoans a ON m.member_id = a.member_id
ORDER BY m.member_id ASC;

DELETE FROM loans WHERE loan_id = 9999;

-- LAB 10
USE score_lab;

CREATE VIEW v_e10_student_avg AS
SELECT sid, AVG(score) AS avg_score
FROM scores GROUP BY sid;

SELECT s.sid, s.sname, a.avg_score
FROM v_e10_student_avg AS a
INNER JOIN students AS s ON a.sid = s.sid
WHERE a.avg_score >= 85
ORDER BY a.avg_score DESC, s.sid ASC;

SHOW CREATE VIEW v_e10_student_avg;

CREATE VIEW v_e10_course_stats AS
SELECT c.cid, c.cname,
    COUNT(sc.sid) AS enrollment_count,
    COUNT(sc.score) AS recorded_count,
    AVG(sc.score) AS avg_score
FROM courses AS c
LEFT JOIN scores AS sc ON c.cid = sc.cid
GROUP BY c.cid, c.cname;

SELECT a.cid, a.cname, t.tname,
    a.enrollment_count, a.recorded_count, a.avg_score
FROM v_e10_course_stats AS a
INNER JOIN courses AS c ON a.cid = c.cid
INNER JOIN teachers AS t ON c.tid = t.tid
WHERE a.recorded_count >= 2 AND a.avg_score >= 84
ORDER BY a.avg_score DESC, a.cid ASC;

UPDATE v_e10_student_avg SET avg_score = 90 WHERE sid = 1;

CREATE VIEW v_e10_high_scores AS
SELECT sid, cid, score
FROM scores
WHERE cid = 101 AND score >= 80;

SELECT sid, cid, score FROM v_e10_high_scores ORDER BY sid ASC;

UPDATE v_e10_high_scores SET score = 75
WHERE sid = 1 AND cid = 101;

SELECT sid, cid, score FROM scores WHERE sid = 1 AND cid = 101;

SELECT sid, cid, score FROM v_e10_high_scores ORDER BY sid ASC;

UPDATE scores SET score = 82
WHERE sid = 1 AND cid = 101;

ALTER VIEW v_e10_high_scores AS
SELECT sid, cid, score
FROM scores
WHERE cid = 101 AND score >= 80
WITH CHECK OPTION;

UPDATE v_e10_high_scores SET score = 75
WHERE sid = 1 AND cid = 101;

SELECT sid, cid, score FROM scores WHERE sid = 1 AND cid = 101;

SHOW CREATE TABLE scores;

UPDATE courses SET cid = 202 WHERE cid = 102;

ALTER TABLE scores DROP FOREIGN KEY fk_score_course;
ALTER TABLE scores ADD CONSTRAINT fk_score_course
    FOREIGN KEY (cid) REFERENCES courses(cid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

UPDATE courses SET cid = 202 WHERE cid = 102;

SELECT c.cid, c.cname, sc.sid, sc.score
FROM courses AS c
INNER JOIN scores AS sc ON c.cid = sc.cid
WHERE c.cid = 202
ORDER BY sc.sid ASC;

UPDATE courses SET cid = 102 WHERE cid = 202;

SELECT c.cid, c.cname, sc.sid, sc.score
FROM courses AS c
INNER JOIN scores AS sc ON c.cid = sc.cid
WHERE c.cid = 102
ORDER BY sc.sid ASC;

ALTER TABLE scores DROP FOREIGN KEY fk_score_course;
ALTER TABLE scores ADD CONSTRAINT fk_score_course
    FOREIGN KEY (cid) REFERENCES courses(cid)
    ON DELETE RESTRICT ON UPDATE RESTRICT;

SHOW CREATE TABLE scores;

DROP VIEW v_e10_high_scores, v_e10_course_stats, v_e10_student_avg;

USE library_lab;

CREATE VIEW v_book_loans AS
SELECT b.book_id, b.title,
       COUNT(l.loan_id) AS total_loans,
       SUM(CASE WHEN l.return_date IS NULL THEN 1 ELSE 0 END) AS unreturned_loans
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title;

SELECT * FROM v_book_loans ORDER BY book_id ASC;

CREATE VIEW v_member_stats AS
SELECT m.member_id, m.member_name,
       COUNT(l.loan_id) AS loan_count,
       AVG(b.price) AS avg_price
FROM members m
JOIN loans l ON m.member_id = l.member_id
JOIN books b ON l.book_id = b.book_id
GROUP BY m.member_id, m.member_name;

SELECT member_id, member_name, loan_count, avg_price
FROM v_member_stats
WHERE loan_count >= 1
ORDER BY member_id ASC;

CREATE VIEW v_expensive_books AS
SELECT book_id, title, price
FROM books
WHERE price > 50
WITH CHECK OPTION;

UPDATE v_expensive_books SET price = 40 WHERE book_id = 102;

SELECT book_id, title, price FROM books WHERE book_id = 102;

SHOW CREATE TABLE loans;

INSERT IGNORE INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date)
VALUES (9999, 11, 101, '2026-12-01', '2026-12-15', NULL);

ALTER TABLE loans DROP FOREIGN KEY fk_loans_book;
ALTER TABLE loans ADD CONSTRAINT fk_loans_book
FOREIGN KEY (book_id) REFERENCES books(book_id)
ON UPDATE CASCADE;

UPDATE books SET book_id = 999 WHERE book_id = 101;

SELECT loan_id, book_id FROM loans WHERE book_id = 999;

UPDATE books SET book_id = 101 WHERE book_id = 999;

ALTER TABLE loans DROP FOREIGN KEY fk_loans_book;
ALTER TABLE loans ADD CONSTRAINT fk_loans_book
FOREIGN KEY (book_id) REFERENCES books(book_id)
ON UPDATE RESTRICT ON DELETE RESTRICT;

DELETE FROM loans WHERE loan_id = 9999;

CREATE VIEW v_member_max_price AS
SELECT m.member_id, MAX(b.price) AS max_price
FROM members m
JOIN loans l ON m.member_id = l.member_id
JOIN books b ON l.book_id = b.book_id
GROUP BY m.member_id;

SELECT DISTINCT m.member_id, m.member_name, b.title, b.price
FROM members m
JOIN loans l ON m.member_id = l.member_id
JOIN books b ON l.book_id = b.book_id
JOIN v_member_max_price v ON m.member_id = v.member_id AND b.price = v.max_price
ORDER BY m.member_id ASC, b.title ASC;

DROP VIEW IF EXISTS v_member_max_price, v_book_loans, v_member_stats, v_expensive_books;

-- LAB 11
USE score_lab;

SHOW CREATE TABLE students;

INSERT INTO students (sid, sname, email) VALUES (1, 'Practice Student', 'e11_new@example.com');

UPDATE students SET email = 'lina@example.com' WHERE sid = 2;

UPDATE students SET sname = NULL WHERE sid = 1;

SHOW CREATE TABLE scores;

UPDATE scores SET score = 120 WHERE sid = 1 AND cid = 101;

INSERT INTO scores (sid, cid, score) VALUES (1, 102, NULL);

SELECT sid, cid, score FROM scores WHERE sid = 1 AND cid = 102;

DELETE FROM scores WHERE sid = 1 AND cid = 102 AND score IS NULL;

ALTER TABLE students ADD CONSTRAINT chk_e11_major
CHECK (major IN ('Computing', 'Undeclared'));

UPDATE students SET major = 'History' WHERE sid = 1;

UPDATE students SET major = 'Undeclared' WHERE sid = 1;

SELECT sid, major FROM students WHERE sid = 1;

UPDATE students SET major = 'Computing' WHERE sid = 1;

ALTER TABLE students DROP CHECK chk_e11_major;

INSERT INTO scores (sid, cid, score) VALUES (999, 102, 84.00);

DELETE FROM courses WHERE cid = 102;

GRANT SELECT, UPDATE ON score_lab.scores TO 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

REVOKE UPDATE ON score_lab.scores FROM 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

REVOKE SELECT ON score_lab.scores FROM 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

USE library_lab;

INSERT INTO books (book_id, title, isbn, price, stock)
VALUES (101, 'Test Book', 'TEST-ISBN-1', 10, 1);

INSERT INTO books (book_id, title, isbn, price, stock)
VALUES (999, 'Test Book', 'ISBN-101', 10, 1);

UPDATE books SET title = NULL WHERE book_id = 101;

ALTER TABLE books ADD CONSTRAINT chk_e11_price CHECK (price > 0);

UPDATE books SET price = -5 WHERE book_id = 101;

ALTER TABLE books DROP CHECK chk_e11_price;

INSERT INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date)
VALUES (9999, 11, 101, '2026-12-01', '2026-12-15', NULL);

UPDATE loans SET book_id = 999 WHERE loan_id = 9999;

DELETE FROM books WHERE book_id = 101;

DELETE FROM loans WHERE loan_id = 9999;

GRANT SELECT, UPDATE ON library_lab.books TO 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

REVOKE UPDATE ON library_lab.books FROM 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

REVOKE SELECT ON library_lab.books FROM 'e11_student'@'localhost';

SHOW GRANTS FOR 'e11_student'@'localhost';

-- LAB 12
USE score_lab;

SET @sid = 1;
SET @name = NULL, @major = NULL;

SELECT sname, major INTO @name, @major
FROM students WHERE sid = @sid;

SELECT @sid AS sid, @name AS student_name, @major AS major;

SET @sid = 999;

SELECT sname, major INTO @name, @major
FROM students WHERE sid = @sid;

SHOW WARNINGS;

SELECT @sid AS requested_id, @name AS old_name, @major AS old_major;

DELIMITER //
CREATE PROCEDURE e12_lookup(IN p_sid INT)
BEGIN
    DECLARE v_name VARCHAR(40);
    DECLARE v_major VARCHAR(40);
    DECLARE v_found BOOLEAN DEFAULT TRUE;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_found = FALSE;

    SELECT sname, major INTO v_name, v_major
    FROM students WHERE sid = p_sid;

    IF v_found THEN
        SELECT p_sid AS sid, v_name AS student_name, v_major AS major;
    ELSE
        SELECT p_sid AS sid, 'Student not found' AS message;
    END IF;
END //
DELIMITER ;

CALL e12_lookup(1);
CALL e12_lookup(999);

SELECT sid, score FROM scores WHERE cid = 101 ORDER BY sid;

DELIMITER //
CREATE PROCEDURE e12_course(IN p_cid INT)
BEGIN
  DECLARE done BOOLEAN DEFAULT FALSE;
  DECLARE grade DECIMAL(5,2);
  DECLARE n INT DEFAULT 0;
  DECLARE graded INT DEFAULT 0;
  DECLARE points DECIMAL(12,2) DEFAULT 0;
  DECLARE cur CURSOR FOR
    SELECT score FROM scores WHERE cid = p_cid ORDER BY sid;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur;
  read_scores: LOOP
    FETCH cur INTO grade;
    IF done THEN
      LEAVE read_scores;
    END IF;
    SET n = n + 1;
    IF grade IS NOT NULL THEN
      SET graded = graded + 1;
      SET points = points + grade;
    END IF;
  END LOOP;
  CLOSE cur;

  SELECT p_cid AS cid, n AS fetched_rows,
    graded AS graded_rows, points AS total_points;
END //
DELIMITER ;

CALL e12_course(101);
CALL e12_course(999);

SELECT COUNT(*) AS practice_rows FROM scores
WHERE sid = 1 AND cid = 102;

DELIMITER //
CREATE PROCEDURE e12_practice(IN p_grade DECIMAL(5,2))
BEGIN
    DECLARE added, changed, removed INT;
    DECLARE first_grade, last_grade DECIMAL(5,2);

    INSERT INTO scores (sid, cid, score) VALUES (1, 102, p_grade);
    SET added = ROW_COUNT();
    SELECT score INTO first_grade FROM scores
    WHERE sid = 1 AND cid = 102;

    UPDATE scores SET score = 88.00 WHERE sid = 1 AND cid = 102;
    SET changed = ROW_COUNT();
    SELECT score INTO last_grade FROM scores
    WHERE sid = 1 AND cid = 102;

    DELETE FROM scores WHERE sid = 1 AND cid = 102;
    SET removed = ROW_COUNT();
    SELECT added, first_grade, changed, last_grade, removed;
END //
DELIMITER ;

START TRANSACTION;
CALL e12_practice(84.00);
ROLLBACK;

SELECT COUNT(*) AS practice_rows FROM scores
WHERE sid = 1 AND cid = 102;
-- Lab 12
USE library_lab;

SET @book_id = 101;
SET @title = NULL, @price = NULL, @stock = NULL;

SELECT title, price, stock INTO @title, @price, @stock
FROM books
WHERE book_id = @book_id;

SELECT @book_id AS book_id, @title AS title, @price AS price, @stock AS stock;

USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_lookup;

DELIMITER //
CREATE PROCEDURE e12_book_lookup(IN p_book_id INT)
BEGIN
    DECLARE v_title VARCHAR(50);
    DECLARE v_price INT;
    DECLARE v_stock INT;
    DECLARE v_found BOOLEAN DEFAULT TRUE;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_found = FALSE;

    SELECT title, price, stock INTO v_title, v_price, v_stock
    FROM books WHERE book_id = p_book_id;

    IF v_found THEN
        SELECT p_book_id AS book_id, v_title AS title,
               v_price AS price, v_stock AS stock;
    ELSE
        SELECT p_book_id AS book_id, 'Book not found' AS message;
    END IF;
END //
DELIMITER ;

CALL e12_book_lookup(101);   -- existing
CALL e12_book_lookup(999);   -- missing

USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_stock;

DELIMITER //
CREATE PROCEDURE e12_book_stock()
BEGIN
    DECLARE done    BOOLEAN DEFAULT FALSE;
    DECLARE v_stock INT;
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_total INT DEFAULT 0;

    DECLARE cur CURSOR FOR
        SELECT stock FROM books ORDER BY book_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_books: LOOP
        FETCH cur INTO v_stock;
        IF done THEN
            LEAVE read_books;
        END IF;
        SET v_count = v_count + 1;
        SET v_total = v_total + v_stock;
    END LOOP;
    CLOSE cur;

    SELECT v_count AS title_count, v_total AS total_copies;
END //
DELIMITER ;

CALL e12_book_stock();

-- Verification with COUNT and SUM
SELECT COUNT(*) AS title_count, SUM(stock) AS total_copies
FROM books;


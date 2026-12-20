SELECT sid, sname, major
FROM students
ORDER BY sid;

SELECT cid, cname, credit
FROM courses
ORDER BY cid;

SELECT sid, cid, score
FROM scores
ORDER BY cid, sid;
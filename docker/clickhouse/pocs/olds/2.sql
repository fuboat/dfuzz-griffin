CREATE TEMPORARY TABLE tab3 (c1 Nullable(String), b String);
INSERT INTO tab3 SELECT 't2a2','t2b2';
SELECT c1 FROM tab3 WHERE c1 != ANY (SELECT c1 FROM tab3);

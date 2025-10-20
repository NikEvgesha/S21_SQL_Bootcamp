CREATE INDEX idx_person_name on person(upper(name));

SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT name
FROM person
where upper(name) = 'KATE'



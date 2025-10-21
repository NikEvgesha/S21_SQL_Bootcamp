CREATE TABLE person_audit (
	created timestamp with time zone NOT NULL DEFAULT current_timestamp,
	type_event char(1) NOT NULL DEFAULT 'I',
	row_id bigint NOT NULL,
	name varchar,
	age integer,
	gender varchar,
	address varchar
);


CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit()
 RETURNS TRIGGER
    LANGUAGE PLPGSQL
	AS
	$$
	BEGIN
		INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address)
		VALUES(current_timestamp,'I', NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);
	    RETURN NULL;
	END;
	$$

CREATE TRIGGER trg_person_insert_audit
AFTER INSERT ON person FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address) VALUES (10,'Damir', 22, 'male', 'Irkutsk');

select * from person_audit;

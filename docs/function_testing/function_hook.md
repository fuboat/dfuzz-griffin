To hook a function in MySQL, we need to create a PROCEDURE and a FUNCTION calling the procedure.
For example, if I want to hook the function ADDTIME ( the function is used like SELECT ADDTIME('00:00:25', '00:12:21') ):
```sql
-- First, create a procedure. It will call the real addtime. It additionally contains an exit handler to ignore exceptions.

DROP PROCEDURE sp_ADDTIME_hook;
DELIMITER $$
CREATE PROCEDURE sp_ADDTIME_hook(IN x0 TIME, IN x1 TIME, OUT result TIME)
BEGIN
    DECLARE exit handler FOR SQLEXCEPTION, NOT FOUND
    BEGIN
        SET result = NULL;
    END;
    SET result = ADDTIME(x0, x1);
END $$
DELIMITER ;

-- Then, create a function. It will call the procedure.

DELIMITER $$
CREATE FUNCTION ADDTIME_hook(x0 TIME, x1 TIME) RETURNS TIME
BEGIN
    CALL sp_ADDTIME_hook(x0, x1, @result);
    RETURN @result;
END
DELIMITER ;

select ADDTIME_hook('00:00:25', '00:12:21');
```

```sql
```

Here is another example for function JSON_SCHEMA_VALID:
```sql
DROP PROCEDURE sp_JSON_SCHEMA_VALID_hook;
DROP FUNCTION JSON_SCHEMA_VALID_hook;
DELIMITER $$

CREATE PROCEDURE sp_JSON_SCHEMA_VALID_hook(IN x0 JSON, IN x1 JSON, OUT result INT)
BEGIN
    DECLARE exit handler FOR SQLEXCEPTION, NOT FOUND
    BEGIN
        SET result = NULL;
    END;
    SET result = JSON_SCHEMA_VALID(x0, x1);
END $$

CREATE FUNCTION JSON_SCHEMA_VALID_hook(x0 JSON, x1 JSON) RETURNS INT
BEGIN
    CALL sp_JSON_SCHEMA_VALID_hook(x0, x1, @result);
    RETURN @result;
END $$

DELIMITER ;

select JSON_SCHEMA_VALID_hook('', '??');
```
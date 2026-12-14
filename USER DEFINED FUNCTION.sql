--- USER DEFINED FUNCTION SYNTAX---
--SQL--
CREATE FUNCTION [database_name.]function_name (parameters)
RETURNS data_type AS
BEGIN
    SQL statements
    RETURN value
END;
    
ALTER FUNCTION [database_name.]function_name (parameters)
RETURNS data_type AS
BEGIN
    SQL statements
    RETURN value
END;
    
DROP FUNCTION [database_name.]function_name;

--pgsql--

CREATE FUNCTION function_name(param_list)
RETURNS return_type
AS $$
DECLARE
    -- Variable declarations
BEGIN
    -- Function logic
    RETURN value;
END;
$$ LANGUAGE plpgsql;

SELECT*FROM DEPARTMENT;


CREATE FUNCTION location_code(LOCATION VARCHAR)
RETURNS CHAR(3) AS
$$
DECLARE RETURN_VALUE CHAR(3);
BEGIN
    RETURN_VALUE := 'NTL';

    IF LOCATION = 'Bangalore' THEN
        RETURN_VALUE := 'bgl';
    ELSIF LOCATION = 'Mumbai' THEN
        RETURN_VALUE := 'mum';
    END IF;

    RETURN RETURN_VALUE;
END;
$$ LANGUAGE plpgsql;

SELECT LOCATION_CODE(location) FROM DEPARTMENT;




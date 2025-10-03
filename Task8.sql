CREATE OR REPLACE PROCEDURE check_salary(
    IN salary NUMERIC,   -- parameter is now called salary
    OUT result TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF salary > 50000 THEN
        result := 'High';
    ELSE
        result := 'Low';
    END IF;
END;
$$;


CALL check_salary(60000, NULL);  
CALL check_salary(30000, NULL);  


CREATE OR REPLACE PROCEDURE check_department(
    IN department VARCHAR(50),
    OUT result TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF department = 'IT' THEN
        result := 'true';
    ELSE
        result := 'false';
    END IF;
END;
$$;

CALL check_department('IT', NULL);
CALL check_department('HR', NULL);



CREATE OR REPLACE FUNCTION get_bonus(salary  NUMERIC)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF salary  > 50000 THEN
        RETURN salary  * 0.1;   
    ELSE
        RETURN salary  * 0.05;  
    END IF;
END;
$$;

SELECT get_bonus(60000); 
SELECT get_bonus(30000); 

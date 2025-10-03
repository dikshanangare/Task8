**Task 8: Stored Procedures and Functions.**

Objective: Learn reusable SQL blocks.

Tools used: pgAdmin.

Deliverables: At least one stored procedure and one function.

Steps:

1)**Create Table for Employee2. The query given below is used to create table.**   

<div style="margin-left: 20px;">


CREATE TABLE Employee2 (

    emp_id SERIAL PRIMARY KEY,

    emp_name VARCHAR(50),

    department VARCHAR(50),

    salary NUMERIC(10,2)

);

</div>

2)**The below query is used to create a procedure that takes a salary as input and returns High or Low using conditional logic; executed with CALL.**

<div style="margin-left: 20px;">

>CREATE OR REPLACE PROCEDURE check_salary(
>
>    IN salary NUMERIC,  
>
>   OUT result TEXT
>
>)
>
>LANGUAGE plpgsql
>
>AS $$
>
>BEGIN
>
>   IF salary > 50000 THEN
>
>       result = 'High';
>
>   ELSE
>
>       result = 'Low';
>
>   END IF;
>
>END;
>
>$$;


**Salary Check Result**

CALL check_salary(60000, NULL);  

| result |
|--------|
| High   |

CALL check_salary(30000, NULL);  


| result |
|--------|
| Low    |


</div>

3)**The below query is used to create a procedure that takes a department as input and returns true or false using conditional logic; executed with CALL.**

<div style="margin-left: 20px;">

>CREATE OR REPLACE PROCEDURE check_department(
>
>    IN department VARCHAR(50),
>
>   OUT result TEXT
>
>)
>
>LANGUAGE plpgsql
>
>AS $$
>
>BEGIN
>
>   IF department = 'IT' THEN
>
>       result = 'true';
>
>   ELSE
>
>       result = 'false';
>
>   END IF;
>
>END;
>
>$$;



**Department Check Result.**

CALL check_department('IT', NULL);


| result |
|--------|
| true   |


CALL check_department('HR', NULL);

| result |
|--------| 
| false  |


</div>

4)**The below query is used to create a function that takes a salary as input and returns the bonus amount (10% if salary ≥ 50000, else 5%) using conditional logic; executed with SELECT.**

<div style="margin-left: 20px;">

>CREATE OR REPLACE FUNCTION get_bonus(salary  NUMERIC)
>
>RETURNS NUMERIC
>
>LANGUAGE plpgsql
>
>AS $$
>
>BEGIN
>
>   IF salary  > 50000 THEN
>
>        RETURN salary  * 0.1;   
>
>    ELSE
>
>
>        RETURN salary  * 0.05;  
>    END IF;
>
>END;
>
>$$;


**Bonus Calculation Result**


SELECT get_bonus(60000); 

| get_bonus |
|-----------|
| 6000.0    |


SELECT get_bonus(30000);


| get_bonus |
|-----------|
| 1500.00   |


</div>

5)**Outcome:**

<div style="margin-left: 20px;">

 The task8 is completed and the Task8.sql file is developed and uploaded to GitHub. 

</div>


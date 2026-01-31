DECLARE
name VARCHAR2(20):='Lokesh';
roll number:=5000;
gender char(1):='M';
isActive boolean :=true;

--fixed lenght 
BEGIN
dbms_output.put_line('Hello '||name||' !');
dbms_output.put_line('Our roll Number : '||roll);
dbms_output.put_line('Gender : '||gender);

-- we can't use thge boolean directly
if not isActive then
dbms_output.put_line('Yes! the user is active ');
else
dbms_output.put_line('No! the user is not active');
end if ;

--if elsif else
if gender=='M'then:
dbms_output.put_line('Male');
elsif gender=='F' then:
dbms_output.put_line('Female');
else 
dbms_ouput.put_line('Others');
end if;

END;


DECLARE
--declaration of variabels
BEGIN
--excution of the block
dbms_output.put_line('Hi letus BEGIN');
--EXCEPTION
--handling the exception
END;


--data types
declare
v_name VARCHAR2(50);
v_age number;
begin
v_name :='&EnterYourName';
v_age:=&ENterYouAge;
dbms_output.put_line('My name is '||v_name||' and I am '||v_age||' years old');
end;
/


--sample practice 
declare 
v_name VARCHAR2(50):='&EnterYourName';
v_salary NUMBER:=&EnterYourSalary;
v_join_date DATE:=TO_DATE('&EnterDate','DD-MM-YYYY');

begin
if v_name='Lokesh' then
dbms_output.put_line('Namesthe Lokesh the manager');
end if;
dbms_output.put_line('Name: '||v_name);
dbms_output.put_line('Salary: '||v_salary);
dbms_output.put_line('Join Date: '||TO_CHAR(v_join_date,'DD-MM-YYYY'));
end;
/


--if conditions
DECLARE
c_number number:=&EnterTheNumber;
BEGIN
IF c_number<0 then
dbms_output.put_line('Negative');
ELSIF c_number>0 then
dbms_output.put_line('Positive');
ELSE
dbms_output.put_line('Zero');
END IF;
END;
/


--basic loop
--counting from 0 to 5
DECLARE
start_c number:=0;
BEGIN
LOOP
exit when start_c=6;
dbms_output.put_line(start_c);
start_c:=start_c+1;
END LOOP;
END;
/

--loop to run from 5 to 0
DECLARE
   i NUMBER := 5;
BEGIN
   LOOP
      DBMS_OUTPUT.PUT_LINE(i);
      i := i - 1;
      EXIT WHEN i = 0;
   END LOOP;
END;
/

--while loop
DECLARE
n NUMBER:=&EnterYourNumber;
sum_c NUMBER:=0;
i NUMBER:=0;
BEGIN
while i<=n loop
sum_c:=sum_c+i;
i:=i+1;
end loop;
dbms_output.put_line('The sum is : '||sum_c);

END;
/

--using for loop to print in the reverse order

BEGIN
FOR i IN REVERSE 1..5 LOOP
dbms_output.put_line('i= '||i);
END LOOP;
END;
/


--using casae to check the department 

DECLARE
dept VARCHAR2(10):='&EnterTheDeptCode';
BEGIN
CASE dept
WHEN 'CSE' THEN
dbms_output.put_line('COMPUTER SCEINCE AND ENGINEERING');
WHEN 'ECE' THEN 
dbms_output.put_line('ELECTRICAL AND  ELECTRONICS');
WHEN 'IT' THEN 
dbms_output.put_line('INFORMATION TECHNOLOGY');
ELSE 
dbms_output.put_line('UNKNOWN DEPARTMENT');
END CASE;
END;
/

--cursor topics
--create the table
CREATE TABLE employees (
  emp_id NUMBER,
  emp_name VARCHAR2(50),
  salary NUMBER
);

INSERT INTO employees VALUES (1, 'Amit', 50000);
INSERT INTO employees VALUES (2, 'Bina', 60000);
INSERT INTO employees VALUES (3, 'Chetan', 55000);
COMMIT;


--CURSURS ;When a query returns more than one row, you need a cursor to process each row one by one.
--implict cursors
--explict cursors

--implict cursors
DECLARE
v_total NUMBER;
BEGIN
select count(*) into v_total from employees ;
dbms_output.put_line('Count of Employees : '||v_total);
END;
/


--cursor syntax
DECLARE
  -- Declare the cursor
  CURSOR cursor_name IS 
    SELECT column1, column2, ... 
    FROM table_name
    WHERE condition;  -- Optional, if you want to filter records
BEGIN
  -- Cursor operations go here
END;
/

--use case
DECLARE
CURSOR emp_cur is select emp_name,salary from employees;
 emp emp_cur%ROWTYPE; 
BEGIN
OPEN emp_cur;
LOOP
FETCH emp_cur into emp;
exit when emp_cur%NOTFOUND;
DBMS_OUTPUT.PUT_LINE('Name: ' ||emp.emp_name || ' | Salary: ' || emp.salary);
END LOOP;
dbms_output.put_line(emp_cur%ROWCOUNT);
CLOSE emp_cur;
END;
/
    
--cursor with for loop
BEGIN
FOR emp_rec in (select emp_name,salary from employees) loop
 DBMS_OUTPUT.PUT_LINE(emp_rec.emp_name || ' earns ' || emp_rec.salary);
  END LOOP;
END;
/


--stored procedures

--syntax 
CREATE OR REPLACE PROCEDURE procedure_name (
  param1 IN datatype,
  param2 OUT datatype
)
IS
  -- declaration section
BEGIN
  -- logic
END;
/


--exmaple of procedure to double the number
CREATE OR REPLACE PROCEDURE doouble_num(
input_num in Number,
res out Number)
is
BEGIN
res:=input_num*2;
END;
/

--to call this procedure
DECLARE 
input_num NUMBER:=&EnterN;
doubled NUMBER;
BEGIN
doouble_num(input_num,doubled);
dbms_output.put_line('The Doubled Number is : '||doubled);
END;
/

--squring the same number

--procedure
CREATE OR REPLACE PROCEDURE squaring(input IN OUT NUMBER)
is
BEGIN
input:=input*input;
END;
/

--calling this procedure
DECLARE
input Number:=&EnterN;
BEGIN
squaring(input);
dbms_output.put_line('The Squared Number :'||input);
END;
/

--functions
--syntax
CREATE OR REPLACE FUNCTION function_name (
  param1 IN datatype
)
RETURN datatype
IS
  -- declarations
BEGIN
  -- logic
  RETURN some_value;
END;
/
--function that returns the cubbe of the number

CREATE OR REPLACE FUNCTION cubing(input IN  number) return number
is 
BEGIN
return input*input*input;
END;
/

--using this function

DECLARE
input NUMBER:=&EnterN;
res NUMBER;
BEGIN
res:=cubing(input);
dbms_output.put_line('Cube is : '||res);
END;

--Create a function to fetch the salary of an employee based on their emp_id
CREATE OR REPLACE FUNCTION get_salary_by_id(p_id IN number)
return NUMBER
is 
v_number employees.salary%TYPE;
BEGIN
SELECT salary INTO v_number FROM employees where emp_id=p_id;
return v_number;
EXCEPTION
WHEN NO_DATA_FOUND THEN
RETURN NULL;
END;
/


--calling this function
DECLARE 
    input_c NUMBER := &EnterN; -- Accepts the input number for employee ID
    res NUMBER; -- Variable to store the returned salary
BEGIN
    -- Call the function to get the salary by ID
    res := get_salary_by_id(input_c);
    
    -- Output the result using DBMS_OUTPUT
    DBMS_OUTPUT.PUT_LINE('Salary is: ' || res);
END;
/

--EXCEPTION HANDLING 
--USER DEFIEND EXCEPTION
--PREDEFIEND 
--WHEN OTHERS


--PREDEFINED error : ZERO_DIVIDE
DECLARE
a NUMBER:=10;
b NUMBER:=10;
result NUMBER;
BEGIN
result:=a/b;
DBMS_OUTPUT.PUT_LINE(result);
EXCEPTION
WHEN ZERO_DIVIDE THEN
 DBMS_OUTPUT.PUT_LINE('Error: Division by zero not allowed');
END;
/


--CUSTOM EXCEPTION
--using raise

DECLARE
ex_negative_input exception;
input NUMBER:=&EnterN;
BEGIN
if input <0 THEN
RAISE ex_negative_input;
else 
dbms_output.put_line('Entered value is correct');
end if;
EXCEPTION
when ex_negative_input then 
 DBMS_OUTPUT.PUT_LINE('Error: Negative input is not allowed');
END;
/


--Triggers 
CREATE OR REPLACE TRIGGER prevent_delete
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
   RAISE_APPLICATION_ERROR(-20001, 'Deletion not allowed on employees table');
END;
/


CREATE TABLE audit_log (
   emp_id NUMBER,
   old_salary NUMBER,
   new_salary NUMBER,
   changed_on DATE
);


--example on trigger
CREATE OR REPLACE TRIGGER salary_audit
AFTER UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
   INSERT INTO audit_log (emp_id, old_salary, new_salary, changed_on)
   VALUES (:OLD.emp_id, :OLD.salary, :NEW.salary, SYSDATE);
END;
/


desc employees;
select * from employees;
UPDATE employees SET salary = 65000 WHERE emp_id = 1;
SELECT * FROM audit_log;

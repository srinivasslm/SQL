/* Adapted from "01 SQL basic queries.sas" (sections 2 and 3: Calculating a
   Column, Conditional Processing) in srinivasslm/SQL.
   The original queries orion.Employee_Payroll and orion.Staff via an
   external course libname (/courses/.../sql). Jenner has no access to that
   library, so this bundle builds small mock orion.Employee_Payroll and
   orion.Staff tables with the same columns the original queries select,
   then runs the author's PROC SQL logic unmodified. */

data orion.Employee_Payroll;
   length Employee_ID 8 Employee_Gender $1 Marital_Status $1 Salary 8;
   input Employee_ID Employee_Gender $ Marital_Status $ Salary;
   datalines;
120102 M S 45200
120103 F M 62500
120104 M M 78900
120105 F S 39800
120106 M M 91200
120107 F S 55000
;
run;

data orion.Staff;
   length Employee_ID 8 Job_Title $20 Salary 8;
   input Employee_ID Job_Title $ Salary;
   datalines;
120201 Manager 48000
120202 Manager 60000
120203 Manager 85000
120204 Director 100000
120205 Director 120000
120206 Director 150000
120207 President 260000
120208 President 320000
;
run;

/* 2. Calculating a Column */
proc sql;
   select Employee_ID, Employee_Gender, Marital_Status,
          Salary, Salary/3 as Tax
      from orion.Employee_Payroll;
quit;

/* 3. Conditional Processing */
proc sql;
 create table work.staff as
 select Employee_ID, Salary,
   case scan(Job_Title,-1,' ')
     when 'Manager' then 'Manager'
     when 'Director' then 'Director'
     when 'Officer' then 'Executive'
     when 'President' then 'Executive'
   end as Level,
   case
      when calculated level='Manager' and Salary < 52000  then 'Low'
	  when calculated  level='Manager' and Salary between 52000 and 72000 then 'Medium'
	  when calculated  level='Manager' and Salary >72000 then 'High'
	  when calculated  level='Director' and Salary < 108000  then 'Low'
	  when calculated  level='Director' and Salary between 108000 and 135000 then 'Medium'
	  when calculated level='Director' and Salary >135000 then 'High'
	  when calculated level='Executive' and Salary < 240000  then 'Low'
	  when calculated level='Executive' and Salary between 240000 and 300000 then 'Medium'
	  when calculated level='Executive' and Salary >300000 then 'High'
   end as Salary_Range
 from orion.Staff
 where calculated level ^=' ';
quit;

proc print data=work.staff;
run;

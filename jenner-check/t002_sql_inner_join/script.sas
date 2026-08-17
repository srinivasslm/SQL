/* Adapted from "04 SQL joins.sas" (section 1: Inner Joins) in
   srinivasslm/SQL. The original joins orion.Employee_Payroll to
   orion.Employee_Addresses via an external course libname
   (/courses/.../sql). Jenner has no access to that library, so this bundle
   builds small mock orion.Employee_Payroll and orion.Employee_Addresses
   tables with the columns the join needs, then runs the author's PROC SQL
   inner join unmodified. */

data orion.Employee_Payroll;
   length Employee_ID 8 Employee_Hire_Date 8;
   format Employee_Hire_Date date9.;
   input Employee_ID Employee_Hire_Date : date9.;
   datalines;
120301 01JAN1970
120302 15JUN1985
120303 01MAR1995
120304 20DEC2005
120305 10JUL1992
;
run;

data orion.Employee_Addresses;
   length Employee_ID 8 Employee_Name $30;
   input Employee_ID Employee_Name & $30.;
   datalines;
120301 Ahmed Al-Khaled
120302 Renee Hastings
120303 Daniel Foust
120304 Miranda Lee
120305 Kanchana Buranasri
;
run;

/* 1. Inner Joins */
proc sql;
title1 'Employees With More Than 30 Years of Service';
title2 'As of December 31,2007';
select Employee_Name  'Employee Name',
       int(('31DEC2007'd-Employee_Hire_Date)/365.25) as YOS 'Year of Service'
   from orion.Employee_Payroll
        inner join
        orion.Employee_Addresses
        on Employee_Payroll.Employee_ID=
           Employee_Addresses.Employee_ID
   where calculated YOS>30
  ;
title;
quit;

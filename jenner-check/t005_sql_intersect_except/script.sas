/* Adapted from "05 SQL set operators.sas" (sections 1 and 2: Using the
   EXCEPT Operator, Using the INTERSECT Operator) in srinivasslm/SQL. The
   original queries orion.Employee_phones, orion.Employee_Addresses,
   orion.Order_fact and orion.Customer via an external course libname
   (/courses/.../sql), and both queries use the CORR keyword. Jenner has no
   access to that library, so this bundle builds small mock tables with the
   columns each query needs; the CORR keyword is dropped since it is not
   currently supported, keeping the EXCEPT/INTERSECT logic itself
   unmodified. */

data orion.Employee_phones;
   length Employee_ID 8;
   input Employee_ID;
   datalines;
120601
120602
120603
120604
;
run;

data orion.Employee_Addresses;
   length Employee_ID 8;
   input Employee_ID;
   datalines;
120601
120602
120605
;
run;

data orion.Order_fact;
   length Customer_ID 8;
   input Customer_ID;
   datalines;
80001
80002
80003
80004
;
run;

data orion.Customer;
   length Customer_ID 8;
   input Customer_ID;
   datalines;
80001
80002
80005
;
run;

/*1.Using the EXCEPT Operator */
proc sql;
select Employee_ID
from orion.Employee_phones
except
select Employee_ID
from orion.Employee_Addresses;
quit;

/*2.Using the INTERSECT Operator */
proc sql;
select Customer_ID
from orion.Order_fact
intersect
select Customer_ID
from orion.Customer;
quit;

/* Adapted from "03 SQL sub queries.sas" (Problem 1a/1b: a query with a
   correlated subquery in the HAVING clause comparing each employee's
   average order quantity against the company-wide average) in
   srinivasslm/SQL. The original queries orion.Order_Fact via an external
   course libname (/courses/.../sql). Jenner has no access to that library,
   so this bundle builds a small mock orion.Order_Fact table with the
   columns the query needs, then runs the author's PROC SQL subquery
   unmodified. */

data orion.Order_Fact;
   length Employee_ID 8 Quantity 8;
   input Employee_ID Quantity;
   datalines;
120401 2
120401 4
120401 6
120402 1
120402 1
120402 2
120403 8
120403 9
120403 10
;
run;

/* Problem 1a: company-wide average quantity */
proc sql;
select avg(Quantity) as MeanQuantity
from orion.Order_Fact
;
quit;

/* Problem 1b: employees whose own average exceeds the company average */
proc sql;
title 'Employees whose Average Quantity Items Sold Exceeds the Company''s Average Items Sold';
select Employee_ID, avg(Quantity) as MeanQuantity format=COMMA10.2
from orion.Order_Fact
group by Employee_ID
having avg(Quantity)> (select avg(Quantity) from orion.Order_Fact)
;
quit;
title;

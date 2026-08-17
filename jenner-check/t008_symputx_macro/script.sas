/* Adapted from "09 Data Step and Sql Interface.sas" (section 1b/1c/1d:
   Creating Macro Variables with the SYMPUTX Routine) in srinivasslm/SQL.
   The original macro prints orion.orders and looks up a name in
   orion.employee_addresses via an external course libname
   (/courses/.../mac1). Jenner has no access to that library, so this
   bundle builds small mock orion.orders and orion.employee_addresses
   tables with the columns the macro needs, then runs the author's
   %EMPORDERS macro (DATA _NULL_ + CALL SYMPUTX feeding a PROC PRINT title)
   unmodified. */

data orion.employee_addresses;
   length Employee_ID 8 Employee_Name $30;
   input Employee_ID Employee_Name $;
   datalines;
121044 Miller_Anthony
121066 Chen_Wei
;
run;

data orion.orders;
   length Employee_ID 8 Order_ID 8 Order_Type $10 Order_Date 8 Delivery_Date 8;
   format Order_Date Delivery_Date date9.;
   input Employee_ID Order_ID Order_Type $ Order_Date : date9. Delivery_Date : date9.;
   datalines;
121044 5001 Retail 01JAN2007 05JAN2007
121044 5002 Internet 03FEB2007 08FEB2007
121066 5003 Retail 12MAR2007 15MAR2007
;
run;

/*1b,1c,1d Modify the macro to include a DATA step; Modify the TITLE statement to display the name of the employee instead of the employee's ID; Call the macro again with a parameter value of 121066*/
%macro emporders(idnum=121044);
data _null_;
	set orion.employee_addresses;
	where Employee_ID=&idnum;
	call symputx('name',Employee_Name);
run;

proc print data=orion.orders noobs;
     var Order_ID Order_Type Order_Date Delivery_Date;
     where Employee_ID=&idnum;
     title "Orders Received by Employee &name";
run;
%mend emporders;

%emporders()
title;

%emporders(idnum=121066)
title;

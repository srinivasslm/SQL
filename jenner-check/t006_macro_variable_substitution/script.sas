/* Adapted from "07 Macro variables.sas" (sections 5bcde and 9: Defining and
   Using Macro Variables for Character Substitution; Macro Variable
   References with Delimiters) in srinivasslm/SQL. The original prints
   orion.customer_dim and orion.organization_dim via an external course
   libname (/courses/.../mac1). Jenner has no access to that library, so
   this bundle builds small mock orion.customer_dim and
   orion.Employee_dim tables with the columns the author's macro-variable
   substitution needs, then runs the PROC PRINT + WHERE/TITLE macro-var
   logic unmodified. */

data orion.customer_dim;
   length Customer_Name $30 Customer_Gender $1 Customer_Age 8 Customer_Group $10;
   input Customer_Name $ Customer_Gender $ Customer_Age Customer_Group $;
   datalines;
Alice_Nguyen F 34 Gold
Ben_Okafor M 41 Internet
Carla_Reyes F 29 Gold
Devan_Cole M 55 Retail
Elin_Torres F 38 Internet
;
run;

data orion.Employee_dim;
   length Employee_ID 8 Employee_Name $30 Employee_Country $2;
   input Employee_ID Employee_Name $ Employee_Country $;
   datalines;
120701 Nadia_Petrov RU
120702 Owen_Baxter US
120703 Priya_Desai IN
;
run;

/*5bcde Defining and Using Macro Variables for Character Substitution*/
options symbolgen;
%let type=Gold;
proc print data=orion.customer_dim;
     var Customer_Name Customer_Gender Customer_Age;
     where Customer_Group contains "&type";
     title "&type Customers";
run;
title;

%let type=Internet;
proc print data=orion.customer_dim;
     var Customer_Name Customer_Gender Customer_Age;
     where Customer_Group contains "&type";
     title "&type Customers";
run;
options nosymbolgen;
title;

/*9 Macro Variable References with Delimiters */
%let DSN=Employee;
%let VAR=Employee;
proc print data=orion.&DSN._dim;
     id &VAR._ID;
     var &VAR._Name &VAR._Country;
     title "Listing of All &VAR.s From orion.&DSN._Dim";
run;

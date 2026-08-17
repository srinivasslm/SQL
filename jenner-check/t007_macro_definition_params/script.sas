/* Adapted from "08 Macro definitions.sas" (section 7: Defining and Using
   Macro Parameters) in srinivasslm/SQL. The original prints
   orion.customer_dim via an external course libname (/courses/.../mac1).
   Jenner has no access to that library, so this bundle builds a small mock
   orion.customer_dim table with the columns the macro needs, then runs the
   author's %MACRO definitions (positional param, then keyword param with a
   default value) unmodified. */

data orion.customer_dim;
   length Customer_Name $30 Customer_Gender $1 Customer_Age 8 Customer_Group $10;
   input Customer_Name $ Customer_Gender $ Customer_Age Customer_Group $;
   datalines;
Alice_Nguyen F 34 Gold
Ben_Okafor M 41 Internet
Carla_Reyes F 29 Catalog
Devan_Cole M 55 Club
Elin_Torres F 38 Internet
;
run;

/*7 Defining and Using Macro Parameters*/
OPTIONS MCOMPILENOTE=ALL;
%macro customer(type);
proc print data=orion.customer_dim;
   var Customer_Name Customer_Gender Customer_Age;
   where Customer_Group contains "&type";
   title "&type Customers";
run;
%mend customer;
OPTIONS MCOMPILENOTE=NONE;

/*7c Call the macro defined in the previous step with a value of Gold for the parameter*/
%customer(Gold)

/*7d Call the macro again, but with a parameter value of Catalog*/
%customer(Catalog)

/*7e Change the positional parameter to a keyword parameter with a default value of Club. */
%macro customer(type=Club);
proc print data=orion.customer_dim;
   var Customer_Name Customer_Gender Customer_Age;
   where Customer_Group contains "&type";
   title "&type Customers";
run;
%mend customer;

/*7f Call the macro defined in the previous step with a value of Internet for the keyword parameter*/
%customer(type=Internet)

/*7g Call the macro and allow the macro to use its default parameter value*/
%customer

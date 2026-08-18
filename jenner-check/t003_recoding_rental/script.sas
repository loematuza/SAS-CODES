/* Recoding Data: Exercise (Problem 1 - rental car data) */
/* Adapted from "L.M Recoding Data-Exercise-Start (1).sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path) with raw CSV headers containing spaces (e.g. "Car Type", "Rental Cost USD").
   Here the same name-literal columns are built inline via datalines instead of
   proc import, since the runner uploads script text only, not sibling data files.
   From the "Rename variables" step onward, this is the original's rename/recode/
   means logic unchanged (Rental_Cost is stored as text below, same as the source
   CSV, so the later input()-based numeric conversion step still does real work). */

data rental;
  length "Car Type"n "Rental Location"n "Rental Purpose"n "Customer Satisfaction"n
         "Fuel Efficiency Rating"n "Vehicle Condition Rating"n "Distance Driven Miles"n 8
         "Rental Cost USD"n $12;
  input "Car Type"n "Rental Location"n "Rental Purpose"n "Customer Satisfaction"n
        "Fuel Efficiency Rating"n "Vehicle Condition Rating"n "Distance Driven Miles"n
        "Rental Cost USD"n $;
  datalines;
1 1 2 4 3 3 120 450.25
2 2 1 3 4 4 340 720.00
3 3 3 5 2 5 80 210.50
4 1 2 4 3 3 150 480.10
1 2 4 2 5 2 500 990.75
3 3 2 5 3 4 60 300.00
2 1 5 1 2 1 900 1500.00
4 2 1 3 4 3 40 150.00
1 3 2 4 4 4 200 600.00
3 1 3 3 3 3 100 350.00
2 3 2 5 5 5 30 180.00
1 1 1 4 3 3 400 780.00
4 3 4 2 2 2 700 1200.00
3 2 2 5 4 4 90 320.00
2 1 2 4 3 3 250 610.00
1 3 3 3 4 3 60 260.00
3 1 2 5 2 4 110 400.00
2 2 1 4 3 3 300 650.00
4 3 5 1 1 1 800 1400.00
1 2 2 4 5 5 70 280.00
;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Rename variables */
data rental;
	set rental;
	rename "Rental Location"n  = Rental_Location
    	   "Car Type"n = Car_Type
    	   "Customer Satisfaction"n = Customer_Satisfaction
    	   "Distance Driven Miles"n= Distance_Driven
    	   "Rental Cost USD"n= Rental_Cost
    	   "Vehicle Condition Rating"n= Vehicle_Condition
    	   "Rental Purpose"n=Rental_Purpose
    	   "Fuel Efficiency Rating"n= Fuel_Efficiency;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Recode Rental location (nominal variable) as text strings */
data rental;
    set rental;
    length _temp $50;
    if Rental_Location = 1 then _temp = "Downtown";
    else if Rental_Location = 2 then _temp = "Airport";
    else if Rental_Location = 3 then _temp = "Suburb";
    drop Rental_Location;
    rename _temp=Rental_Location;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Recode Rental_Purpose (nominal variable) as text strings */
data rental;
    set rental;
    length _temp $50;
    if Rental_Purpose = 1 then _temp = "Business";
    else if Rental_Purpose = 2 then _temp = "Leisure";
    else if Rental_Purpose = 3 then _temp = "Relocation";
    else if Rental_Purpose = 4 then _temp = "Emergency";
     else if Rental_Purpose = 5 then _temp = "Other";
    drop Rental_Purpose;
    rename _temp=Rental_Purpose;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Calculate descriptive statistics */
proc means data=rental;
run;

/* Convert Rental_Cost (quantitative variable) to numeric data type */
data rental;
  set rental;
  _temp= input(Rental_Cost,best32.);
  drop Rental_Cost;
  rename _temp=Rental_Cost;
  run;

/* Calculate descriptive statistics of Rental_Cost (quantitative variable) by Rental_Purpose (categorical variable) */
proc means data=rental;
   class Rental_Purpose;
   var Rental_Cost;
run;

/* Calculate descriptive statistics of Vehicle_Condition (quantitative variable) by Rental_Location (categorical variable) */
proc means data=rental;
   class Rental_Location;
   var Vehicle_Condition;
run;

/* Calculate descriptive statistics of Car_Type (quantitative variable) by Fuel_Efficiency (categorical variable) */
proc means data=rental;
   class Car_Type;
   var Fuel_Efficiency;
run;

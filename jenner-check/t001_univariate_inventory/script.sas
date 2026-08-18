/* Univariate Analysis: Exercise (Problem 1 - product inventory data) */
/* Adapted from "Univariate Analysis-Exercise-Start (1).sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path); here the same columns (ProductID, ProductCategory, WarehouseLocation,
   UnitsSold, AverageDaysInInventory) are supplied inline via datalines since the
   runner uploads script text only, not sibling data files. Logic and PROC options
   are otherwise unchanged from the original. */

data inventory;
  length ProductID $4 ProductCategory $20 WarehouseLocation $10;
  input ProductID $ ProductCategory $ WarehouseLocation $ UnitsSold AverageDaysInInventory;
  datalines;
P001 Toys North 120 1.2
P002 Toys East 340 5.5
P003 Toys South 450 12.0
P004 Toys North 610 20.0
P005 Toys East 300 30.0
P006 Toys South 450 45.0
P007 Electronics North 880 60.0
P008 Electronics East 220 75.0
P009 Electronics South 410 90.0
P010 Electronics North 500 110.0
P011 Clothing East 150 130.0
P012 Clothing South 700 150.0
P013 Clothing North 450 175.0
P014 Clothing East 290 200.0
P015 Books South 380 225.0
P016 Books North 410 250.0
P017 Books East 500 275.0
P018 SportingGoods South 650 300.0
P019 SportingGoods North 180 330.0
P020 SportingGoods West 90 365.0
;
run;

/* Print data */
proc print data=inventory (obs=10);
run;

/* Calculate descriptive statistics */
proc means data=inventory n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=inventory order=freq;
  tables WarehouseLocation  ProductCategory /norow nocol nopercent;
run;

/* Plot WarehouseLocation (categorical variable) */
proc sgplot data=inventory;
   vbar WarehouseLocation /categoryorder=respdesc;
run;

/* Plot ProductCategory (categorical variable) */
proc sgplot data=inventory;
   vbar ProductCategory /categoryorder=respdesc;
run;

/* Plot UnitsSold (quantitative variable) */
proc sgplot data=inventory;
   histogram UnitsSold /scale=count binwidth=80 binstart=40;
run;

/* Plot AverageDaysInInventory (quantitative variable) */
proc sgplot data=inventory;
   histogram AverageDaysInInventory/scale=count binwidth=40 binstart=20;
run;

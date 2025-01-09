/* Univariate Analysis: Exercise */

/*
Problem 1

Please take a look at the attached product inventory data.
- Q: What is the shortest and longest average days in inventory?
- A: Shortest 1.2000000 , Longest 365.0000000
- Q: What is the median units sold?
- A: 450.0000000
- Q: Which warehouse location is least frequent?
- A: West
- Q: Which product category is most frequent?
- A: Toys
- Q: Plot each variable. What is noteworthy about the distribution of average days in inventory?
- A: In 0 days there are more products and in 100 days there are no products available.
*/
proc import datafile="/home/u63994267/02-Introduction/03-Univariate Analysis/Univariate Analysis-Exercise-Data1.csv"out=inventory replace;
  guessingrows=max; 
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


/*
Problem 2

Please take a look at the attached employee salary data.
- Q: Which education level is most frequent?
- A: Associate Degree
- Q: What is the youngest and oldest age?
- A: Youngest 20.0000000  Oldest 65.0000000
- Q: What is the median salary?
- A: 46222.00
- Q: Which department is least frequent?
- A: Engineering
- Q: Plot each variable. What is noteworthy about the distribution of age?
- A: There are less people in the age of Sixties in departments
*/
proc import datafile="/home/u63994267/02-Introduction/03-Univariate Analysis/Univariate Analysis-Exercise-Data2.csv"out=salary replace;
  guessingrows=max; 
run;

/* Print data */
proc print data=salary (obs=10);
run;

/* Calculate descriptive statistics */
proc means data=salary n nmiss mean std min median max;
run;


/*Calculate frequencies for categorical variables*/
proc freq data=salary order=freq;
  tables EducationLevel Department /norow nocol nopercent;
run;

/* Plot Department (categorical variable) */
proc sgplot data=salary;
   vbar Department /categoryorder=respdesc;
run;

/* Plot EducationLevel (categorical variable) */
proc sgplot data=salary;
   vbar EducationLevel /categoryorder=respdesc;
run;

/* Plot Age (quantitative variable) */
proc sgplot data=salary;
   histogram Age /scale=count binwidth=7 binstart=3.5;
run;

/* Plot AnnualSalary (quantitative variable) */
proc sgplot data=salary;
   histogram AnnualSalary /scale=count binwidth=10000 binstart=5000;
run;

/*
Problem 3

Please take a look at the attached customer satisfaction data.
- Q: What is the fewest and most number of complaints?
- A: Fewest 1.0000000 , Most 5.0000000
- Q: What is the median response time?
- A: 4.5000000
- Q: Which service type is least frequent?
- A: Billing
- Q: Which customer satisfaction issue is most frequent?
- A: Response time
- Q: Plot each variable. What is noteworthy about the distribution of the number of complaints?
- A: They are constantly increasing
*/
proc import datafile="/home/u63994267/02-Introduction/03-Univariate Analysis/Univariate Analysis-Exercise-Data3.csv"out=Customer replace;
  guessingrows=max; 
run;

/* Print data */
proc print data=Customer (obs=10);
run;

/* Calculate descriptive statistics */
proc means data=Customer n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=Customer order=freq;
  tables ServiceType CustomerSatisfaction /norow nocol nopercent;
run;

/* Plot ServiceType (categorical variable) */
proc sgplot data=Customer;
   vbar ServiceType /categoryorder=respdesc;
run;

/* Plot CustomerSatisfaction (categorical variable) */
proc sgplot data=Customer;
   vbar CustomerSatisfaction /categoryorder=respdesc;
run;

/* Plot ResponseTime_Hours (quantitative variable) */
proc sgplot data=Customer;
   histogram ResponseTime_Hours /scale=count binwidth=1 binstart=0.5;
run;

/* Plot NumberOfComplaints (quantitative variable) */
proc sgplot data=Customer;
   histogram NumberOfComplaints /scale=count binwidth=0.5 binstart=0.25;
run;



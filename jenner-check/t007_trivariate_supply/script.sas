/* Trivariate Analysis: Exercise (Problem 1 - supply chain data) */
/* Adapted from "L.M Trivariate Analysis-Exercise-Start (1).sas_" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path); here the same columns (ProductType, ShippingMethod, SupplierRegion,
   DefectRate, LeadTime, OrderFrequency) are supplied inline via datalines since the
   runner uploads script text only, not sibling data files. Logic and PROC options
   (three-way PROC FREQ, grouped PROC MEANS, PROC SGPANEL, PROC SORT + BY-group
   PROC CORR, colorresponse PROC SGPLOT) are otherwise unchanged from the original. */

data supply;
  length ProductType $10 ShippingMethod $4 SupplierRegion $16;
  input ProductType $ ShippingMethod $ SupplierRegion $ DefectRate LeadTime OrderFrequency;
  datalines;
Apparel sea SouthAmerica 2.1 25 18
Apparel sea SouthAmerica 2.3 27 19
Apparel air SouthAmerica 3.5 8 22
Apparel sea Asia 1.9 30 16
Electronic air Asia 5.5 7 12
Electronic air Asia 5.8 6 11
Electronic sea Asia 3.2 28 14
Electronic air Europe 5.2 9 13
Furniture sea Europe 2.0 32 20
Furniture road Europe 1.5 12 25
Furniture road SouthAmerica 1.7 14 24
Apparel road Asia 2.5 15 17
Apparel sea Europe 2.2 26 18
Electronic sea SouthAmerica 3.0 29 15
Electronic road Europe 4.0 13 10
Furniture sea Asia 1.8 31 21
Furniture air Europe 2.6 10 19
Apparel sea SouthAmerica 2.0 24 18
Electronic air SouthAmerica 5.6 7 12
Furniture road Asia 1.6 13 23
;
run;

/* Print data */
proc print data=supply (obs=10);
run;

/* Calculate unique value counts of ProductType by ShippingMethod by SupplierRegion (3 categorical variables) */
proc freq data= supply order=freq;
  Tables ProductType*ShippingMethod*SupplierRegion / norow nocol nopercent;
  run;

/* 2 Categorical Variables & 1 Quantitative Variable */

/* Calculate descriptive statistics of DefectRate (quantitative variable) by ProductType and ShippingMethod (2 categorical variables) */
proc means data=supply;
  class ProductType ShippingMethod;
  var DefectRate;
run;

/* Plot DefectRate (quantitative variable) by ProductType and ShippingMethod (2 categorical variables) */
proc sgpanel data=supply;
panelby ProductType;
vbox DefectRate/ category =ShippingMethod;
run;

/* Calculate correlation coefficients between LeadTime and DefectRate (2 quantitative variables) by ShippingMethod (categorical variable) */
/* Need to first sort data by ShippingMethod (categorical variable) */
proc sort data=supply;
 by ShippingMethod;
 run;

proc corr data=supply;
  by ShippingMethod;
  var DefectRate LeadTime;
  run;

  /* Calculate correlation coefficients between LeadTime, DefectRate, and OrderFrequency (3 quantitative variables) */
proc corr data=supply;
var LeadTime DefectRate OrderFrequency;
run;

/* Plot LeadTime, DefectRate, and OrderFrequency (3 quantitative variables) */
proc sgplot data=supply;
  scatter x=LeadTime y=DefectRate / colorresponse=OrderFrequency colormodel=TwoColorRamp;
run;

/* Calculate descriptive statistics of LeadTime (quantitative variable) by ShippingMethod (categorical variable) */
proc means data=supply;
   class ShippingMethod;
   var LeadTime;
run;

/* Plot LeadTime (quantitative variable) by ShippingMethod (categorical variable) */
proc sgplot data=supply;
   vbox LeadTime / category=ShippingMethod;
run;

/* Calculate descriptive statistics */
proc means data=supply n nmiss mean std min median max;
run;

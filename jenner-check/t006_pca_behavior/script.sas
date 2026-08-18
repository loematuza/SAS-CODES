/* PCA (Principal Component Analysis) Integration: Exercise (Problem 1 - customer behavior data) */
/* Adapted from "PCA Application-Exercise-Start (2).sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path) then flagged 5 specific row numbers (893, 135, 555, 40, 931) as outliers in
   a 1000+-row dataset. Here a small inline datalines sample (20 rows, with two rows
   deliberately far outside the rest to stand in for the outliers) replaces the CSV
   import, and the outlier row numbers are adjusted to match this bundle's row
   count; the standardize/PCA logic itself (PROC STDIZE, PROC PRINCOMP with and
   without a fixed component count) is unchanged from the original. */

data behavior;
  input CustomerID PurchaseFreq AvgSpend WebVisits LoyaltyScore;
  datalines;
1 5 120 20 60
2 6 140 22 62
3 4 110 18 58
4 7 150 25 65
5 5 125 21 61
6 8 160 27 68
7 4 115 19 59
8 6 135 23 63
9 5 128 20 60
10 7 145 24 64
11 4 118 17 57
12 6 138 22 62
13 5 122 19 59
14 8 165 28 69
15 4 112 18 58
16 7 148 26 66
17 5 130 21 61
18 6 142 23 64
19 90 900 5 5
20 2 30 95 8
;
run;

/* Print data */
proc print data=behavior(obs=10);
run;

/* Show data info */
proc contents data=behavior;
run;

/*PREPROCESSING

PCA requires:
 - No missing values
 - Only quantitative variables
 - Standardized data
*/

/* Count missing values */
proc means data=behavior nmiss;
run;
/* Standardize the data */
proc stdize data=behavior out=behavior_standardized;
run;

/* Print standardized data */
proc print data=behavior_standardized(obs=10);
run;

/* PRINCIPAL COMPONENT ANALYSIS */

/* Perform PCA with no set number of principal components */
proc princomp data=behavior_standardized out=behavior_pca plots=none;
run;


/* Perform PCA again, but with 4 principal components */
proc princomp data=behavior_standardized out=behavior_pca plots=score(ncomp=2) n=4;
run;


/* Print extreme outliers (rows 19-20 stand in for the original's flagged rows) */
data behavior_outliers;
    set behavior;
    if _n_ in (19,20);
run;

proc print data=behavior_outliers;
run;

/* Remove extreme outliers from original dataset */
data behavior_clean;
    set behavior;
    if _n_ not in (19,20);
run;

/* Standardize the cleaned data */
proc stdize data=behavior_clean out=behavior_clean_standardized;
run;

/* Re-run PCA after removing outliers */
proc princomp data=behavior_clean_standardized out=behavior_clean_pca plots=none;
run;

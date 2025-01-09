/* PCA (Principal Component Analysis) Integration: Exercise */

/*
Problem 1

Please analyze the attached customer behavior data (where each row/observation is 
one customer) to identify potential groups of customers with similar characteristics 
(i.e., clusters) as well as potential outliers.

- Q1: How many extreme outliers are in the data?
- A1: 5
- Q2: What are the row numbers of the extreme outliers?
- A2: 893, 135, 555,40,931
- Q3: After deleting the extreme outliers, how many principal components are retained 
(using the Kaiser Rule)?
- A3: 4
- Q4: After deleting the extreme outliers, what is the total variance explained by all 
retained principal components?
- A4: 58.11%
- Q5: After deleting the extreme outliers, how many potential clusters are in the data?
- A5: 2
*/
/* Load data */
proc import datafile="/home/u63994267/PCA Application/PCA Application-Exercise-Data1.csv" out=behavior replace;
	guessingrows=max;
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


/* Print extreme outliers */
data behavior_outliers;
    set behavior;
    if _n_ in (893,135,555,40,931);
run;

proc print data=behavior_outliers;
run;
/* Remove extreme outliers from original dataset */
data behavior;
    set behavior;
    if _n_ not in (893,135,555,40,931);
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


/* Print extreme outliers */
data behavior_outliers;
    set behavior;
    if _n_ in (893,135,555,40,931);
run;

proc print data=behavior_outliers;
run;
/* Remove extreme outliers from original dataset */
data behavior;
    set behavior;
    if _n_ not in (893,135,555,40,931);
run;

/* Show data info */
proc contents data=behavior;
run;


/* 
/*
Problem 2

Please analyze the attached corporate travel expense data (where each row/observation 
is one  travel expense) to identify potential groups of travel expenses with similar 
characteristics (i.e., clusters) as well as potential outliers.

- Q1: How many extreme outliers are in the data?
- A1: 4
- Q2: What are the row numbers of the extreme outliers?
- A2: 272, 149,694, 313
- Q3: After deleting the extreme outliers, how many principal components are retained 
(using the Kaiser Rule)?
- A3: 4
- Q4: After deleting the extreme outliers, what is the total variance explained by all 
retained principal components?
- A4:67.64% 
- Q5: After deleting the extreme outliers, how many potential clusters are in the data?
- A5: 1
*/
proc import datafile="/home/u63994267/PCA Application/PCA Application-Exercise-Data2.csv" out=travel replace;
	guessingrows=max;
run;

/* Print data */
proc print data=travel(obs=10);
run;

/* Show data info */
proc contents data=travel;
run;

/*PREPROCESSING 

PCA requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=travel nmiss;
run;
/* Standardize the data */
proc stdize data=travel out=travel_standardized;
run;

/* Print standardized data */
proc print data=travel_standardized(obs=10);
run;

/* PRINCIPAL COMPONENT ANALYSIS */

/* Perform PCA with no set number of principal components */
proc princomp data=travel_standardized out=travel_pca plots=none;
run;

/* Perform PCA again, but with 4 principal components */
proc princomp data=travel_standardized out=travel_pca plots=score(ncomp=2) n=4;
run;

/* Print extreme outliers */
data travel_outliers;
    set travel;
    if _n_ in (272,149,694,313);
run;

proc print data=travel_outliers;
run;
/* Remove extreme outliers from original dataset */
data travel;
    set travel;
    if _n_ not in (272,149,694,313);
run;

/* Show data info */
proc contents data=travel;
run;

/*PREPROCESSING 

PCA requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=travel nmiss;
run;
/* Standardize the data */
proc stdize data=travel out=travel_standardized;
run;

/* Print standardized data */
proc print data=travel_standardized(obs=10);
run;

/* PRINCIPAL COMPONENT ANALYSIS */

/* Perform PCA with no set number of principal components */
proc princomp data=travel_standardized out=travel_pca plots=none;
run;

/* Perform PCA again, but with 4 principal components */
proc princomp data=travel_standardized out=travel_pca plots=score(ncomp=2) n=4;
run;

/* Print extreme outliers */
data travel_outliers;
    set travel;
    if _n_ in (272,149,694,313);
run;

proc print data=travel_outliers;
run;
/* Remove extreme outliers from original dataset */
data travel;
    set travel;
    if _n_ not in (272,149,694,313);
run;

/* Show data info */
proc contents data=travel;
run;
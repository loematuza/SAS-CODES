/* Cluster Creation: Exercise */

/*
Problem 1

Please analyze the attached suppler data (where each row/observation is one supplier) and create clusters of suppliers with similar characteristics.

- Q1: What is the optimal number of clusters?
- A1: 3
- Q2: How many observations are in each cluster?
- A2: Cluster 1 has 25 observations , Cluster 2 has 25 observations and cluster 3 has 50 observations

*/
/* Load data */
proc import datafile="/home/u63994267/Cluster Creation/Cluster Creation-Exercise-Data1.csv" out=supplier replace;
	guessingrows=max;
run;

/* Print data */
proc print data=supplier(obs=10);
run;

/* Show data info */
proc contents data=supplier;
run;

/* 
PREPROCESSING 

Cluster analysis requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=supplier nmiss;
run;

/* Keep rows with no missing values */
data supplier;
    set supplier;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=supplier nmiss;
run;

/* Standardize the data */
proc stdize data=supplier out=supplier_standardized;
run;

/* Print standardized data */
proc print data=supplier_standardized(obs=10);
run;

/* CLUSTER ANALYSIS */

/* Identify clusters using dendrogram */
proc cluster data=supplier_standardized method=ward outtree=supplier_cluster;
run;

/* Create clusters */
proc tree data=supplier_cluster out=supplier_cluster n=3 noprint;
run;
/* Count number of observations in each cluster */
proc freq data=supplier_cluster;
	tables CLUSTER / nocum;
run;



/*
Problem 2

Please analyze the attached data about publicly traded pharmaceutical companies (where each 
row/observation is one company) and create clusters of companies with similar characteristics.

- Q1: What is the optimal number of clusters?
- A1: 2
- Q2: How many observations are in each cluster?
- A2: Cluster 1 has 25 observations and cluster 2 has 75 observations

*/
/* Load data */
proc import datafile="/home/u63994267/Cluster Creation/Cluster Creation-Exercise-Data2.csv" out=pharmaceutical replace;
	guessingrows=max;
run;

/* Print data */
proc print data=pharmaceutical(obs=10);
run;

/* Show data info */
proc contents data=pharmaceutical;
run;

/* 
PREPROCESSING 

Cluster analysis requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=pharmaceutical nmiss;
run;

/* Keep rows with no missing values */
data  pharmaceutical;
    set pharmaceutical;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=pharmaceutical nmiss;
run;

/* Standardize the data */
proc stdize data=pharmaceutical out=pharmaceutical_standardized;
run;

/* Print standardized data */
proc print data=pharmaceutical_standardized(obs=10);
run;

/* CLUSTER ANALYSIS */

/* Identify clusters using dendrogram */
proc cluster data=supplier_standardized method=ward outtree=pharmaceutical_cluster;
run;

/* Create clusters */
proc tree data=pharmaceutical_cluster out=pharmaceutical_cluster n=2 noprint;
run;
/* Count number of observations in each cluster */
proc freq data=pharmaceutical_cluster;
	tables CLUSTER / nocum;
run;


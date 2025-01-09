proc import datafile="/home/u63994267/Lab project 4/Lab Project 4-Data.csv" out=wine replace;
    guessingrows=max;
run;

/* Print data */
proc print data=wine(obs=10);
run;

/* Show data info */
proc contents data=wine;
run;

/* Convert fixed acidity (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wine;
    set wine;
    _temp = input(compress("fixed acidity"n, '0123456789.', 'k'), best32.);
    drop "fixed acidity"n;
    rename _temp="fixed acidity"n;
run;

/* Convert volatile acidity (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wine;
    set wine;
    _temp = input(compress("volatile acidity"n, '0123456789.', 'k'), best32.);
    drop "volatile acidity"n;
    rename _temp="volatile acidity"n;
run;

/* Convert free sulfur dioxide (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wine;
    set wine;
    _temp = input(compress("free sulfur dioxide"n, '0123456789.', 'k'), best32.);
    drop "free sulfur dioxide"n;
    rename _temp="free sulfur dioxide"n;
run;


/* Convert alcohol	 (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wine;
    set wine;
    _temp = input(compress(alcohol, '0123456789.', 'k'), best32.);
    drop alcohol;
    rename _temp=alcohol;
run;

/* Convert quality(quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */ 
    data wine;
    set wine;
    _temp = input(compress(quality, '0123456789.','k'),best32.);
    drop quality;
    rename _temp=quality;
run;

/* Print data */
proc print data=wine(obs=10);
run;

/* Count missing values */
proc means data=wine nmiss;
run;

/* Keep rows with no missing values */
data wine;
    set wine;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=wine nmiss;
run;

/* Create subset containing only quantitative variables */
data wine_subset;
    set wine;
    drop ID color;
run;

/* Show subset info */
proc contents data=wine_subset;
run;


/* 
PREPROCESSING 

PCA requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=wine nmiss;
run;

/* Standardize the data */
proc stdize data=wine out=wine_standardized;
run;

/* Print standardized data */
proc print data=wine_standardized(obs=10);
run;

/* PRINCIPAL COMPONENT ANALYSIS */

/* Perform PCA with no set number of principal components */
proc princomp data=wine_standardized out=wine_pca plots=none;
run;

/* Perform PCA again, but with 2 principal components */
proc princomp data=wine_standardized out=wine_pca plots=score(ncomp=2) n=2;
run;

/* IDENTIFY AND REMOVE EXTREME OUTLIERS */

/* Print extreme outliers */
data wine_outliers;
    set wine;
    if _n_ in (4295, 150);
run;

proc print data=wine_outliers;
run;

/* Remove extreme outliers from original dataset */
data wine;
    set wine;
    if _n_ not in (4295, 150);
run;

/* Show data info */
proc contents data=wine;
run;

/* 
PREPROCESSING AFTER REMOVING OUTLIERS

PCA requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=wine nmiss;
run;

/* Standardize the data */
proc stdize data=wine out=wine_standardized;
run;

/* Print standardized data */
proc print data=wine_standardized(obs=10);
run;


/* PRINCIPAL COMPONENT ANALYSIS */

/* TODO: Set section title */
title "Principal Component Analysis";

/* Perform PCA with 2 principal components */
proc princomp data=wine_standardized out=wine_pca plots=none n=2;
run;

/* Plot the principal components */
proc sgplot data=wine_pca;
	scatter x=Prin1 y=Prin2;
run;

/* Add observation numbers to PCA output for subsequent merge */
data wine_pca;
	set wine_pca;
	obsnum = _n_;
run;

/* Rename variables */
data wine;
	set wine;
	rename "fixed acidity"n = fixed_acidity	
    	"volatile acidity"n = volatile_acidity	
    	"citric acid"n = citric_acid
    	"residual sugar"n = residual_sugar
    	"free sulfur dioxide"n = sulfur_dioxide;
run;
/* CLUSTER ANALYSIS USING HIERARCHICAL CLUSTERING */

/* TODO: Set section title */
title "Hierarchical Clustering";

/* Identify clusters using dendrogram */
proc cluster data=wine_pca outtree=wine_tree method=ward notie noprint;
	var Prin1 Prin2;
	id obsnum;
run;

/* TODO: Create clusters */
proc tree data=wine_tree out=wine_cluster_hierarchical n=2;
	id obsnum;
run;

/* Clean cluster output */
data wine_cluster_hierarchical;
	set wine_cluster_hierarchical;
	keep obsnum CLUSTER;
	rename CLUSTER=CLUSTER_HIERARCHICAL;
run;

/* Sort cluster output for subsquent merge */
proc sort data=wine_cluster_hierarchical;
	by obsnum;
run;

/* Merge cluster output into PCA output */
data wine_pca;
    merge wine_pca wine_cluster_hierarchical;
    by obsnum;
run;

/* Plot the principal components with clusters */
proc sgplot data=wine_pca;
	scatter x=Prin1 y=Prin2 / group=CLUSTER_HIERARCHICAL;
run;

/* Add observation numbers to original data for subsequent merge */
data wine;
	set wine;
	obsnum = _n_;
run;

/* Merge cluster output into original data */
data wine;
    merge wine wine_cluster_hierarchical;
    by obsnum;
    drop obsnum;

/* Count number of observations in each cluster */
proc freq data=wine;
	tables CLUSTER_HIERARCHICAL / nocum;
run;

/* TODO: Calculate unique value counts of each nominal variable for each cluster (in %) */
proc freq data=wine;
    tables CLUSTER_HIERARCHICAL*color / nocum nofreq nocol nopercent;
run;

/* TODO: Calculate the average of each quantitative variable for each cluster */
proc means data=wine mean;
	var fixed_acidity volatile_acidity citric_acid residual_sugar chlorides	sulfur_dioxide density pH sulphates alcohol quality;
	class CLUSTER_HIERARCHICAL;
run;

/* CLUSTER ANALYSIS USING K-MEANS CLUSTERING */

/* TODO: Set section title */
title "K-Means Clustering";

/* TODO: Create clusters */
proc fastclus data=wine_pca out=wine_cluster_kmeans noprint maxclusters=2;
	var prin1 prin2;
	id obsnum;
run;

/* Clean cluster output */
data wine_cluster_kmeans;
	set wine_cluster_kmeans;
	keep obsnum CLUSTER;
	rename CLUSTER=CLUSTER_KMEANS;
run;

/* Sort cluster output for subsquent merge */
proc sort data=wine_cluster_kmeans;
	by obsnum;
run;

/* Merge cluster output into PCA output */
data wine_pca;
    merge wine_pca wine_cluster_kmeans;
    by obsnum;
run;

/* Plot the principal components with clusters */
proc sgplot data=wine_pca;
	scatter x=Prin1 y=Prin2 / group=CLUSTER_KMEANS;
run;

/* Add observation numbers to original data for subsequent merge */
data wine;
	set wine;
	obsnum = _n_;
run;

/* Merge cluster output into original data */
data wine;
    merge wine wine_cluster_kmeans;
    by obsnum;
    drop obsnum;
run;

/* Count number of observations in each cluster */
proc freq data=wine;
	tables CLUSTER_KMEANS / nocum;
run;

/* TODO: Calculate unique value counts of each nominal variable for each cluster (in %) */
proc freq data=wine;
    tables CLUSTER_KMEANS*color/ nocum nofreq nocol nopercent;
   
run;

/* TODO: Calculate the average of each quantitative variable for each cluster */
proc means data=wine mean;
	var fixed_acidity volatile_acidity citric_acid residual_sugar chlorides	sulfur_dioxide density pH sulphates alcohol quality;
	class CLUSTER_KMEANS;
run;


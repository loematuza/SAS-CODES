/* Cluster Description: Exercise */

/* Load data */
/* TODO: CHANGE FILE NAME! */
proc import datafile="/home/u63994267/Cluster Description/Cluster Description-Exercise-Data.csv" out=location replace;
	guessingrows=max;
run;

/* Print data */
proc print data=location(obs=10);
run;

/* Show data info */
proc contents data=location;
run;

/* 
PREPROCESSING 

Cluster analysis requires:
 - No missing values
 - Only quantitative variables
 - Standardized data 
*/

/* Count missing values */
proc means data=location nmiss;
run;

/* Keep rows with no missing values */
data location;
    set location;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=location nmiss;
run;

/* Create subset containing only quantitative variables */
/* TODO: CHANGE VARIABLES! */
data location_subset;
    set location;
    drop Location_ID Region;
run;

/* Show subset info */
proc contents data=location_subset;
run;

/* Standardize the data */
proc stdize data=location_subset out=location_standardized;
run;

/* Print standardized data */
proc print data=location_standardized(obs=10);
run;

/* Add observation number to standardized data for subsequent merge */
data location_standardized;
	set location_standardized;
	obsnum = _n_;
run;

/* CLUSTER ANALYSIS */

/* Identify clusters using dendrogram */
proc cluster data=location_standardized outtree=location_tree method=ward print=0 notie plots(maxpoints=10000)=dendrogram(vertical);
	id obsnum;
run;

/* Create clusters */
/* TODO: CHANGE NUMBER OF CLUSTERS! */
proc tree data=location_tree out=location_cluster n=2 noprint;
	id obsnum;
run;

/* Sort cluster subset for subsquent merge */
proc sort data=location_cluster;
	by obsnum;
run;

/* Add observation number to original data for subsequent merge */
data location;
	set location;
	obsnum = _n_;
run;

/* Merge original data with cluster subset */
data location(drop=obsnum);
    merge location location_cluster(keep=obsnum CLUSTER);
    by obsnum;
run;

/* Print data (Note: Now contains CLUSTER variable) */
proc print data=location(obs=10);
run;

/* Count number of observations in each cluster */
proc freq data=location;
	tables CLUSTER / nocum;
run;

/* Calculate unique value counts (in %) of each nominal variable for each cluster (i.e., % within each cluster) */
/* TODO: CHANGE VARIABLES! */
proc freq data=location;
    tables CLUSTER* Region	/ nocum nofreq nocol nopercent;
run;

/* Calculate the average of each quantitative variable for each cluster */
proc means data=location mean;
	class CLUSTER;
run;


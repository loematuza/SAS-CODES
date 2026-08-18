/* Cluster Creation: Exercise (Problem 1 - supplier data) */
/* Adapted from "Cluster Creation-Exercise-Start (1).sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path); here a small inline datalines sample with the same shape (one row per
   supplier, quantitative delivery/quality/cost metrics, a few rows with a missing
   value to exercise the cmiss() filter) replaces it, since the runner uploads
   script text only, not sibling data files. Everything from "Show data info"
   onward -- the missing-value check, cmiss() filter, PROC STDIZE, PROC CLUSTER
   (ward), PROC TREE, and the cluster PROC FREQ -- is the original logic
   unchanged. */

data supplier;
  input SupplierID DeliveryDays QualityScore DefectRate CostIndex;
  datalines;
1 3 95 0.5 40
2 4 92 0.8 42
3 2 97 0.3 38
4 3 94 0.6 41
5 5 90 1.0 45
6 25 60 5.5 90
7 27 58 6.0 92
8 24 62 5.2 88
9 26 59 5.8 91
10 23 63 5.0 87
11 14 78 2.5 65
12 15 76 2.8 67
13 13 80 2.2 63
14 16 75 3.0 68
15 12 82 2.0 61
16 3 96 0.4 39
17 26 57 6.2 93
18 15 77 2.6 66
19 4 93 0.7 .
20 24 61 5.4 89
;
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

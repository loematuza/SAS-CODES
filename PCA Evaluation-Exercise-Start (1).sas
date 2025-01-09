/* PCA (Principal Component Analysis) Evaluation: Exercise */

/*
Problem 1

Please analyze the attached corporate wellness program data (where each row/observation is 
one corporate wellness program) to identify potential groups of corporate wellness programs 
with similar characteristics (i.e., clusters) as well as potential outliers.

Q1: How many principal components were retained (using the Kaiser Rule)?
A1: 5

Q2: How many variables do the first and second principal components replace?
A2: 2.84969424  and 2.04829569 variables respectively

Q3: What is the variance explained by the first and second principal components?
A3: 23.75% and 17.07%  variance respectively

Q4: What is the total variance explained by all retained principal components?
A4: 79%

Q5: Which two variables are most strongly (positively or negatively) correlated with the 
first and second principal components?
A5: Employee health score (0.520182) and participation rate(0.486862) for Prin1
    Turnover rate (0.534139) and Employee Engagement (-.466984) for Prin2

Q6: Are there any potential clusters or outliers in the data?
A6: The scatter plot does not indicate any obvious clustering of data points. This suggests that the first two principal components do not naturally group the data into distinct clusters. Instead, there may be some underlying continuous distribution or gradual relationships among variables.
    While there are no extreme outliers in the plot, a few points are relatively distant from the central mass of data, indicating they might be outliers.
*/
/* Load data */
proc import datafile="/home/u63994267/PCA Evaluation/PCA Evaluation-Exercise-Data1.csv" out=wellness replace;
	guessingrows=max;
run;

/* Print data */
proc print data=wellness(obs=10);
run;

/* Show data info */
proc contents data=wellness;
run;

/* Convert participation_rate (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wellness;
    set wellness;
    _temp = input(compress(participation_rate, '0123456789.', 'k'), best32.);
    drop participation_rate;
    rename _temp=participation_rate;
run;

/* Convert program_duration (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data wellness;
    set wellness;
    _temp = input(compress(program_duration, '0123456789.', 'k'), best32.);
    drop program_duration;
    rename _temp=program_duration;
run;

/* Print data */
proc print data=wellness(obs=10);
run;

/* Show data info */
proc contents data=wellness;
run;

/* Count missing values */
proc means data=wellness nmiss;
run;
/* Keep rows with no missing values */
data wellness;
    set wellness;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=wellness nmiss;
run;

/* Create subset containing only quantitative variables */
data wellness_subset;
    set wellness;
    drop industry program_type;
run;

/* Show subset info */
proc contents data=wellness_subset;
run;

/* Standardize the data */
proc stdize data=wellness_subset out=wellness_standardized;
run;

/* Print standardized data */
proc print data=wellness_standardized(obs=10);
run;

proc princomp data=wellness_standardized out=wellness_pca plots=none;
run;

proc princomp data=wellness_standardized out=wellness_pca plots=none n=5;
run;
/* Print the PCA output data */
proc print data=wellness_pca(obs=10);
run;

/* Plot the principal components */
proc sgplot data=wellness_pca;
	scatter x=Prin1 y=Prin2;
run;



/*
Problem 2

Please analyze the attached loan application data (where each row/observation is one 
loan application) to identify potential groups of loan applications with similar 
characteristics (i.e., clusters) as well as potential outliers.

Q1: How many principal components were retained (using the Kaiser Rule)?
A1: 5

Q2: How many variables do the first and second principal components replace?
A2: 2.78861198   and 1.89295215 variables respectively

Q3: What is the variance explained by the first and second principal components?
A3: 30.98%	and 21.03% variance respectively 

Q4: What is the total variance explained by all retained principal components?
A4: 92.01%

Q5: Which two variables are most strongly (positively or negatively) correlated with the 
first and second principal components?
A5: Applicants income (0.548488) and Loan Amount (0.540352) for Prin1
    Loan Tenure (0.486926) and Credit Score (-.495093) for Prin2

Q6: What are the clusters in the data?
A6: From the scatter plot, there do not appear to be distinct or well-defined clusters. The points are relatively dispersed across the two principal component axes (Prin1 and Prin2) without clear grouping or separation. This suggests that the data does not naturally fall into distinct groups in the two-dimensional space of the first two principal components.
*/
/* Load data */
proc import datafile="/home/u63994267/PCA Evaluation/PCA Evaluation-Exercise-Data2.csv" out=loan replace;
	guessingrows=max;
run;

/* Print data */
proc print data=loan(obs=10);
run;

/* Show data info */
proc contents data=loan;
run;

/* Convert Default_Probability	 (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Default_Probability	, '0123456789.', 'k'), best32.);
    drop Default_Probability;
    rename _temp=Default_Probability;
run;

/* Convert Applicant_Age (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Applicant_Age, '0123456789.', 'k'), best32.);
    drop Applicant_Age;
    rename _temp=Applicant_Age;
run;

/* Convert Applicant_Income	 (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Applicant_Income, '0123456789.', 'k'), best32.);
    drop Applicant_Income;
    rename _temp=Applicant_Income;
run;

/* Convert Interest_Rate (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Interest_Rate, '0123456789.', 'k'), best32.);
    drop Interest_Rate;
    rename _temp=Interest_Rate;
run;

/* Convert Loan_Tenure (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Loan_Tenure, '0123456789.', 'k'), best32.);
    drop Loan_Tenure;
    rename _temp=Loan_Tenure;
run;

/* Convert Approval_Time (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Approval_Time, '0123456789.', 'k'), best32.);
    drop Approval_Time;
    rename _temp=Approval_Time;
run;

/* Convert Loan_Amount (quantitative variable) to numeric data type */
/* Note: This keeps only numbers and decimal points */
data loan;
    set loan;
    _temp = input(compress(Loan_Amount, '0123456789.', 'k'), best32.);
    drop Loan_Amount;
    rename _temp=Loan_Amount;
run;

/* Print data */
proc print data=loan(obs=10);
run;

/* Show data info */
proc contents data=loan;
run;

/* Count missing values */
proc means data=loan nmiss;
run;
/* Keep rows with no missing values */
data loan;
    set loan;
    if cmiss(of _all_) = 0 then output;
run;

/* Count missing values */
proc means data=loan nmiss;
run;

/* Create subset containing only quantitative variables */
data loan_subset;
    set loan;
    drop Loan_Type Region Loan_Purpose;
run;

/* Show subset info */
proc contents data=loan_subset;
run;

/* Standardize the data */
proc stdize data=loan_subset out=loan_standardized;
run;

/* Print standardized data */
proc print data=loan_standardized(obs=10);
run;

proc princomp data=loan_standardized out=loan_pca plots=none;
run;

proc princomp data=loan_standardized out=loan_pca plots=none n=5;
run;
/* Print the PCA output data */
proc print data=loan_pca(obs=10);
run;

/* Plot the principal components */
proc sgplot data=loan_pca;
	scatter x=Prin1 y=Prin2;
run;



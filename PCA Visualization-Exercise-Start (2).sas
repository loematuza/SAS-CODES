/* PCA (Principal Component Analysis) Visualization: Exercise */

/*
Problem 1

Please analyze the attached retail store sales performance data to identify potential groups of stores 
with similar characteristics (i.e., clusters) as well as potential outliers.

- Q1: Examine the principal component loadings (a.k.a. eigenvectors). Which variables are most strongly (positively or 
negatively) correlated with each principal component? What does this mean for the interpretation of the 
principal components?
- A1: Prin 1 is strongly correlated to store size (0.375),Employees (0.373), traffic (0.372)Therefore retail stores which are more inclined to Prin1 have high store size, high employees size and high traffic
      Prin 2 is strongly correlated to Discount rate (0.895), Promotions(0.374), Monthly sales(0.162).Therefore retail stoes that are more inclined to Prin 2 have High discount rates, high promotions and high monthly sales
- Q2: Examine the principal component plot. Do you notice any potential clusters and/or potential 
outliers in the data?
- A2:Along the Prin1 axis:

On the left: There’s a cluster of stores with negative Prin1 values. These could represent smaller stores or those with lower traffic and fewer employees.
In the middle: We see a tightly packed group of stores with Prin1 values around zero. These might be moderately sized stores with average operational factors.
On the right: There's another cluster of stores with positive Prin1 values. These are likely larger stores, with high traffic, more employees, and possibly higher monthly sales.

Along Prin2 axis:
 Within each group shows that even stores of similar sizes and traffic levels may have different promotional and discount strategies 
The three distinct clusters along Prin1 suggest that there are natural groupings among the stores—perhaps small, medium, and large in scale.This plot visualizes the diversity in store operations. You can see clear distinctions in size and traffic (Prin1), but at the same time, it reveals that not all stores within each group behave the same way when it comes to their discount and promotional strategies (Prin2)

Prin1 outliers (horizontal extremes):
Stores on the far left (Prin1 < -4) are small operations with low traffic, few employees, and modest sales.
Stores on the far right (Prin1 > 4) could be large or flagship stores with higher traffic, more employees, and increased sales.

Prin2 outliers (vertical extremes):
Points high on Prin2 (close to 1.5) suggest stores using aggressive promotions or special tactics.
Points low on Prin2 (close to -1.5) indicate stores offering deep discounts, possibly at the cost of margins.
*/
proc import datafile="/home/u63994267/PCA-Visualization/PCA Visualization-Exercise-Data1.csv" out=sales replace;
	guessingrows=max;
run;

/* Print data */
proc print data=sales(obs=10);
run;

/* Calculate correlation coefficients */
proc corr data=sales noprob;
run;
/* Standardize the data */
/* Note: This subtracts the mean from each value and then divides by the standard deviation */
proc stdize data=sales out=sales_standardized;
run;
/* Print standardized data */
proc print data=sales_standardized(obs=10);
run;

/* Perform PCA with 2 principal components */
/* Note: Examine the "Eigenvectors" table to answer Q1 */
proc princomp data=sales_standardized out=sales_pca n=2 plots=none;
run;

/* Print the PCA output data */
proc print data=sales_pca(obs=10);
run;
/* Calculate correlations among the principal components */
/* Note: Principal components always have a mean of 0 */
/* Note: Principal components are always uncorrelated with each other */
proc corr data=sales_pca noprob;
	var Prin1 Prin2;
run;
/* Plot the principal components */
/* Note: Examine this plot to answer Q2 */
proc sgplot data=sales_pca;
	scatter x=Prin1 y=Prin2;
run;


/*
Problem 2

Please analyze the attached startup funding data to identify potential groups of startups with similar 
characteristics (i.e., clusters) as well as potential outliers.

- Q1: Examine the principal component loadings (a.k.a. eigenvectors). Which variables are most strongly (positively or 
negatively) correlated with each principal component? What does this mean for the interpretation of the 
principal components?
- A1: Cap_Invest_MUSD (0.432144),Funding_MUSD (0.428945) and Experience_Yrs (0.426609), , all have high positive correlation , indicating that these factors heavily influence Prin1. This suggests that larger funding, capital investment, and years of experience are major drivers behind the variance captured by Prin1.
    Investors (0.610014) and Rev_Growth_Rate (0.464748) have strong positive correlations, meaning Prin2 captures patterns related to the number of investors and revenue growth.
    Team_Size (-0.390141) and Experience_Yrs (-0.360653) have negative loadings, implying that these two factors are inversely related to investors and revenue growth.
    
- Q2: Examine the principal component plot. Do you notice any potential clusters and/or potential 
outliers in the data?
- A2: There seem to be two distinct clusters in the data, which might represent two different types of businesses:
Cluster 1 (around negative Prin1 values): These could be smaller startups with less experience and smaller teams but more focused on rapid scaling and attracting investors, as suggested by higher Prin2 values.
Cluster 2 (around positive Prin1 values): These might represent larger, more experienced businesses with significant capital investment and operational capacity, likely less reliant on scaling rapidly or attracting new investors, hence lower Prin2 values.

Outliers can be seen as points that are either far away from the main concentration of points or fall outside the general boundary of the two clusters. There are some points further from the central density of each cluster, particularly at the edges of both Prin1 and Prin2 axes (e.g., around ±4 on Prin1 and ±4 on Prin2).
*/

proc import datafile="/home/u63994267/PCA-Visualization/PCA Visualization-Exercise-Data2.csv" out=funding replace;
	guessingrows=max;
run;

/* Print data */
proc print data=funding(obs=10);
run;

/* Calculate correlation coefficients */
proc corr data=funding noprob;
run;
/* Standardize the data */
/* Note: This subtracts the mean from each value and then divides by the standard deviation */
proc stdize data=funding out=funding_standardized;
run;
/* Print standardized data */
proc print data=funding_standardized(obs=10);
run;

/* Perform PCA with 2 principal components */
/* Note: Examine the "Eigenvectors" table to answer Q1 */
proc princomp data=funding_standardized out=funding_pca n=2 plots=none;
run;

/* Print the PCA output data */
proc print data=funding_pca(obs=10);
run;
/* Calculate correlations among the principal components */
/* Note: Principal components always have a mean of 0 */
/* Note: Principal components are always uncorrelated with each other */
proc corr data=funding_pca noprob;
	var Prin1 Prin2;
run;
/* Plot the principal components */
/* Note: Examine this plot to answer Q2 */
proc sgplot data=funding_pca;
	scatter x=Prin1 y=Prin2;
run;


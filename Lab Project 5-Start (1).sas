/* Lab Project 5 */

/* 
Part A
Please perform a product-level association rule analysis to identify which 
products customers often buy together and answer the following questions:

- Q1: What are the top 3 most frequently purchased products?
- A1: Nest® Learning Thermostat 3rd Gen-USA - Stainless Steel ,Nest® Cam Outdoor Security Camera - USA, Nest® Cam Indoor Security Camera - USA

- Q2: What percentage of transactions include those products?
- A2: 20.06 , 13.52, 13.20

- Q3: Which product association rule has the highest lift? Please state 
the association rule using the format we've used in previous exercises 
(i.e., "If a customer purchases ...").
- A3: If customer purchase Nest® Cam Outdoor Security Camera - USA, then they are 1.58 times more likely 
to buy Nest® Cam Indoor Security Camera - USA (and vice versa), which occurs in 2.81% of all transactions.

- Q4: Which product association rule has the highest support? Please state 
the association rule using the format we've used in previous exercises 
(i.e., "If a customer purchases ...").
- A4:If customer purchase Nest® Cam Outdoor Security Camera - USA, then they are 1.58 times more likely 
to buy Nest® Cam Indoor Security Camera - USA (and vice versa), which occurs in 2.81% of all transactions. 

- Q5: Should the Google Merchandise Store make recommendations on their product 
pages based on association rules with highest lift or highest support? Why?
- A5: For the Google Merchandise Store, recommendations based on highest lift are generally better because they can highlight unique, high-relevance pairings that improve the personalization of the shopping experience. This approach may drive more engagement and encourage customers to add additional items that naturally complement their current selection. However, a hybrid approach—prioritizing high lift and filtering for a minimum level of support—could provide balance by ensuring the recommended items are both relevant and reasonably popular.


/* TODO: Update file */
proc import datafile="/home/u63994267/Lab Project 5/Lab Project 5-Data.csv" out=mydata replace;
	guessingrows=max;
run;

/* Print data to check format */
proc print data=mydata(obs=10);
run;


/* Reshape data from list to long format */
/* TODO: Update variable in "do" loop */
data mydata;
	set mydata;
	obsnum=_n_;
	do i=1 to countw(product, ",");
		item=scan(product, i, ",");
		output;
	end;
	keep obsnum item;
run;

/* Print data again to verify the changes */
proc print data=mydata(obs=10);
run;


/* Proceed with association rule analysis as usual... */

/* Create a metadata catalog for association analysis */
proc dmdb data=mydata dmdbcat=metadata;
	id obsnum;
	class item;
run;

/* Calculate frequent itemsets in the data */
proc assoc data=mydata dmdbcat=metadata out=itemsets;
	customer obsnum;
	target item;
run;

/* Print itemsets to examine the results */
proc print data=itemsets(obs=10);
run;

/* Generate association rules from the calculated itemsets */
proc rulegen in=itemsets out=rules;
run;

/* Sort the association rules by lift, confidence, and support for prioritization */
proc sort data=rules;
    by descending LIFT descending CONF descending SUPPORT;
run;

/* Print sorted rules to examine the results */
proc print data=rules(obs=10);
run;

/* Sort the association rules by lift, confidence, and support for prioritization */
proc sort data=rules;
    by descending SUPPORT descending LIFT descending CONF;
run;

/* Print sorted rules to examine the results */
proc print data=rules(obs=10);
run;


/*

Part B
Please perform a category-level association rule analysis to identify which 
product categories customers often buy together and answer the following questions:

- Q6: What are the top 3 most frequently purchased product categories?
- A6: Nest-USA , Apparel, Office

- Q7: What percentage of transactions include those product categories?
- A7: 46.39 , 32.42 , 14.06 

- Q8: Which product category association rule has the highest lift? Please 
state the association rule using the format we've used in previous exercises 
(i.e., "If a customer purchases ...").
- A8: If customer purchases Lifestyle, then they are 3.77 times more likely 
to buy Drinkware (and vice versa), which occurs in 2.59% of all transactions. 


- Q9: Which product category association rule has the highest support? Please 
state the association rule using the format we've used in previous exercises 
(i.e., "If a customer purchases ...").
- A9: If customer purchases Office, then they are 1.36 times more likely 
to buy Apparel (and vice versa), which occurs in 6.21% of all transactions. 



- Q10: Should the Google Merchandise Store make recommendations on their 
product category pages based on association rules with highest lift or highest 
support? Why?
- A10: Using highest support on product category pages helps the store deliver recommendations that align with customer browsing behavior, featuring popular item combinations that have broad appeal.
*/
/* TODO: Update file */
proc import datafile="/home/u63994267/Lab Project 5/Lab Project 5-Data.csv" out=mydata replace;
	guessingrows=max;
run;

/* Print data to check format */
proc print data=mydata(obs=10);
run;


/* Reshape data from list to long format */
/* TODO: Update variable in "do" loop */
data mydata;
	set mydata;
	obsnum=_n_;
	do i=1 to countw("Product Category"n, ",");
		item=scan("Product Category"n, i, ",");
		output;
	end;
	keep obsnum item;
run;

/* Print data again to verify the changes */
proc print data=mydata(obs=10);
run;


/* Proceed with association rule analysis as usual... */

/* Create a metadata catalog for association analysis */
proc dmdb data=mydata dmdbcat=metadata;
	id obsnum;
	class item;
run;

/* Calculate frequent itemsets in the data */
proc assoc data=mydata dmdbcat=metadata out=itemsets;
	customer obsnum;
	target item;
run;

/* Print itemsets to examine the results */
proc print data=itemsets(obs=10);
run;

/* Generate association rules from the calculated itemsets */
proc rulegen in=itemsets out=rules;
run;

/* Sort the association rules by lift, confidence, and support for prioritization */
proc sort data=rules;
    by descending LIFT descending CONF descending SUPPORT;
run;

/* Print sorted rules to examine the results */
proc print data=rules(obs=10);
run;

/* Sort the association rules by lift, confidence, and support for prioritization */
proc sort data=rules;
    by descending SUPPORT descending LIFT descending CONF;
run;

/* Print sorted rules to examine the results */
proc print data=rules(obs=10);
run;

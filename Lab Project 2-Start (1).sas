/* Lab Project 2 */

/*
Imagine you're a data analyst at a global video game company. You've been asked to provide input for the company's new game development strategy. To this end, you've been given the attached historical dataset which contains sales data (in millions of units) along with critic and user review scores obtained from Metacritic.com. Despite the dataset’s age, the company believes there may be valuable lessons in consumer preferences, platform performance, and the role of critic/user reviews. Your task is to explore a subset of the data that you're interested in, such as a subset of platforms, years, genres, and/or ratings (by removing any rows that you want to exclude from your analysis) with the goal of uncovering 5 key insights that can improve the company's new game development strategy. To do so, please first preprocess the data and then explore the data using exploratory data analysis techniques (i.e., uni-/bi-/trivariate analyses).

To preprocess the data, please:
- Rename the variables for your convenience
- Ensure the following categorical variables are properly encoded:
  - Platform: 1=Atari, 2=Bandai, 3=Microsoft, 4=NEC, 5=Nintendo, 6=Panasonic, 7=PC, 8=Sega, 9=Sony
  - Rating: 1=E (Everyone, age 0+), 2=E10+ (Everyone, age 10+), 3=T (Teenager, age 13+), 4=M (Mature, age 17+), 5=AO (Adults Only, age 18+)
- Ensure that all quantitative variables are numeric data types (i.e., NUM)
- Remove any rows with missing values
- Remove any rows that you want to exclude from your analysis
- Remove any variables that aren't part of your analysis
- Save the final dataset as a CSV file

After exploring the data using uni-/bi-/trivariate analyses, please answer the following questions:
- Q: Which subset of the data did you focus your analysis on?
- A: Sales, Genre, Platform, Rating, Critic Score, Critic Count, User Score and Developer

- Q: What is your 1st key insight?
- A: According to NA Sales  Microsoft dominates Shooter games, Sony excels across multiple genres like Platform, Fighting, and Miscellaneous, while Nintendo shines in Racing and Platform games.
    These 3 platforms are notable for consistently having higher mean sales in specific genres compared to others
    
- Q: What is your 2nd key insight?
- A: According to EU Sales
Shooter and Racing games show the highest average sales, especially on Sony, Microsoft, and Nintendo platforms.
Nintendo has standout sales in Racing games, but low performance in Adventure and Sports genres.
Sony consistently performs well across multiple genres, particularly in Action, Shooter, and Platform games.

- Q: What is your 3rd key insight?
- A: Shooter and Fighting are the most favorably rated genres, while Puzzle and Platform are least favored.

- Q: What is your 4th key insight?
- A: The correlations for Critic Score, Critic Count and User Score are positive and statistically significant. The strongest correlation is between Critic_Score and User_Score.

- Q: What is your 5th key insight?
- A: Top rated Developers like Ascaron Entertainment GmbH, BioWare, Epic Games, and Team Ninja have mean ratings of 4.00.
     Nintendo stands out with a low mean rating of 1.00, which might indicate a significant number of poor ratings or a lack of data (as they have 11 observations). 
*/
proc import datafile="/home/u63994267/Lab project 2/Lab Project 2-Data.csv" out=gaming replace;
    guessingrows=max;
run;

proc print data=gaming(obs=10);
run;

/* Rename variables */
data gaming;
	set gaming;
	rename "Year of Release"n = Release_Yr	
    	"NA Sales"n = NA_Sales
    	"EU Sales"n = EU_Sales
    	"JP Sales"n = JP_Sales
    	"Other Sales"n = Other_Sales
    	"Critic Score"n = Critic_Score	
    	"Critic Count"n = Critic_Count
    	"User Score"n = User_Score
    	"User Count"n = User_Count;
run;

/* Print data */
proc print data= gaming (obs=10);
run;

/* Recode Platform (nominal variable) as text strings */
data gaming;
    set gaming;
    length _temp $50;
    if Platform	 = 1 then _temp = "Atari";
    else if Platform = 2 then _temp = "Bandai";
    else if Platform = 3 then _temp = "Microsoft";
    else if Platform = 4 then _temp = "NEC";
    else if Platform = 5 then _temp = "Nintendo";
    else if Platform = 6 then _temp = "Panasonic";
    else if Platform = 7 then _temp = "PC";
    else if Platform = 8 then _temp = "Sega";
    else if Platform = 9 then _temp = "Sony";
    drop Platform;
    rename _temp=Platform;
run;

/* Print data */
proc print data= gaming (obs=10);
run;

/* Recode Rating (ordinal variable) as numeric values in inherent order */
data gaming;
    set gaming;
    if Rating = "E" then _temp = 1;
    else if Rating = "E10+" then _temp = 2;
    else if Rating = "T" then _temp = 3;
    else if Rating = "M" then _temp = 4;
    else if Rating = "AO" then _temp = 5;
    drop Rating;
    rename _temp=Rating;
run;

/* Print data */
proc print data= gaming (obs=10);
run;

proc contents data=gaming;
run;

/* Convert User_Score (quantitative variable) to numeric data type */
/* FYI: Any text strings will generate errors in the log and become missing values */
data gaming;
    set gaming;
    _temp = input(User_Score, best32.);
    drop User_Score;
    rename _temp=User_Score;
run;

/* Convert Other_Sales (quantitative variable) to numeric data type */
/* FYI: Any text strings will generate errors in the log and become missing values */
data gaming;
    set gaming;
    _temp = input(Other_Sales, best32.);
    drop Other_Sales;
    rename _temp=Other_Sales;
run;

/* Convert JP_Sales (quantitative variable) to numeric data type */
/* FYI: Any text strings will generate errors in the log and become missing values */
data gaming;
    set gaming;
    _temp = input(JP_Sales, best32.);
    drop JP_Sales;
    rename _temp=JP_Sales;
run;

/* Convert EU_Sales (quantitative variable) to numeric data type */
/* FYI: Any text strings will generate errors in the log and become missing values */
data gaming;
    set gaming;
    _temp = input(EU_Sales, best32.);
    drop EU_Sales;
    rename _temp=EU_Sales;
run;

/* Convert Critic_Count (quantitative variable) to numeric data type */
/* FYI: Any text strings will generate errors in the log and become missing values */
data gaming;
    set gaming;
    _temp = input(Critic_Count, best32.);
    drop Critic_Count;
    rename _temp=Critic_Count;
run;

/* Print data */
proc print data= gaming (obs=10);
run;

/* Count missing values */
proc means data=gaming nmiss;
run;
/* Keep rows with no missing values */
data gaming;
  set gaming;
  if cmiss(of _all_)=0 then output;
run;
/* Count missing values */
proc means data=gaming nmiss;
run;

/* Calculate descriptive statistics of NA_Sales (quantitative variable) by Genre and Platform (2 categorical variables) */
proc means data=gaming;
  class Genre Platform;
  var NA_Sales;
run;


/* Calculate descriptive statistics of EU_Sales (quantitative variable) by Genre and Platform (2 categorical variables) */
proc means data=gaming;
  class Genre Platform;
  var EU_Sales;
run;

/* Calculate descriptive statistics of Rating (quantitative variable) Genre (categorical variable) */
proc means data=gaming;
   class Genre;
   var Rating;
run;

/* Calculate correlation coefficients between Critic Score, Critic count, and User score (3 quantitative variables) */
proc corr data=gaming;
var Critic_Score Critic_Count User_Score;
run;

/* Plot Critic Score, Critic count, and User score (3 quantitative variables) */
proc sgplot data=gaming;
  scatter x=Critic_Score y=Critic_Count / colorresponse=User_Score colormodel=TwoColorRamp;
run; 

/* Calculate descriptive statistics of Rating (quantitative variable) Genre (categorical variable) */
proc means data=gaming;
   class Developer;
   var Rating	;
run;

/* Delete variables */
data gaming;
	set gaming;
    drop "VAR1"n 
    	"Name"n 
    	"Release_Yr"n 
    	"Other_Sales"n;
run;

/* Print data */
proc print data= gaming(obs=10);
run;

/* Save data as CSV file */
proc export data=gaming outfile="/home/u63994267/Lab project 2/Lab Project 2-Data.csv-Final.csv" replace;
run;


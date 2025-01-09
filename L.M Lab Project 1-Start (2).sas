/* Lab Project 1 */

/*
You have been hired as a consultant by EduAnalytics, a consulting firm specializing in providing 
insights to educational institutions. Your client, Bright Future High School, is interested in 
understanding the factors that influence student performance on exams. The school administration 
believes that by analyzing student performance data, they can tailor their educational strategies 
to improve outcomes and address disparities among different student groups. The dataset you have 
been provided contains students' gender, race/ethnicity, parental level of education, type of 
lunch received, whether they completed a test preparation course, and their scores in math, 
reading, and writing. Your goal is to explore the data using exploratory data analysis techniques 
(i.e., univariate, bivariate, and trivariate analyses) to uncover five (5) key insights that can 
help Bright Future High School develop strategies to enhance student performance.

- Q: What is your 1st key insight?
- A: The minimum score for math is 0, suggesting that some students scored extremely low on math compared to reading and writing, where the minimum scores are relatively higher. All the maximum values are 100, implying that at least some students scored perfectly in each category.

- Q: What is your 2nd key insight?
- A: Students whose parents had a Master's Degree or Bachelor's Degree were less likely not to take the test prep course compared to those whose parents had lower education levels
     Overall, the table suggests a possible relationship between higher parental education and a higher likelihood of completing a test preparation course, but most students, regardless of parental education, did not complete the course
     
- Q: What is your 3rd key insight?
- A: The mean reading score is higher for students who completed the test preparation course compared to those who did not.This suggests that completing the test preparation course could be associated with improved reading scores
     However,completing the test prep course seems to have no positive influence on the math score
     
- Q: What is your 4th key insight?
- A: Female students belonging to Group C with parents with some degree are perfoming better other female students
     Male students belonging to Group C with parents with high school education are perfoming better than other male students
     
- Q: What is your 5th key insight?
- A: All three variables (math, reading, and writing scores) are strongly positively correlated with each other. The strongest relationship is between reading and writing scores, while the correlations involving math scores are slightly lower but still strong and statistically significant. This suggests that students who do well in one of these areas tend to do well in the others as well.
*/

proc import datafile="/home/u63994267/Lab project 1/Lab Project 1-Data.csv" out=Education replace;
guessingrows=max;
run;

/* Print data */
proc print data=Education (obs=10);
run;

/* Calculate descriptive statistics */
proc means data=Education n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=Education order=freq;
  tables Parental_Education  test_prep_course;
run;

/* Plot Parental_Education (categorical variable) */
proc sgplot data=Education;
   vbar Parental_Education /categoryorder=respdesc;
run;

/* Calculate frequencies for test_prep_course by gender (2 categorical variables) */
proc freq data=Education order=freq;
   tables test_prep_course*gender /norow nocol nopercent;
run;

/* Calculate frequencies for test_prep_course by Parents_Education (2 categorical variables) */
proc freq data=Education order=freq;
   tables test_prep_course*Parental_Education /norow nocol nopercent;
run;

/* Calculate descriptive statistics of math_score (quantitative variable) by test_prep_course (categorical variable) */
proc means data=Education;
   class test_prep_course;
   var math_score;
run;

/* Calculate descriptive statistics of reading_score (quantitative variable) by test_prep_course (categorical variable) */
proc means data=Education;
   class test_prep_course;
   var reading_score;
run;

/* Calculate descriptive statistics of writing_score (quantitative variable) by test_prep_course (categorical variable) */
proc means data=Education;
   class test_prep_course;
   var writing_score;
run;

/* Calculate unique value counts of gender by race_ethnicity by parental_education  (3 categorical variables) */
proc freq data= Education order=freq;
  Tables gender*race_ethnicity*parental_education / norow nocol nopercent;
  run;

/* Calculate correlation coefficients between math_score, reading_score, and writing_score (3 quantitative variables) */
proc corr data=Education;
var math_score reading_score writing_score;
run;

/* Plot LeadTime, DefectRate, and OrderFrequency (3 quantitative variables) */
proc sgplot data=Education;
  scatter x=math_score y=reading_score / colorresponse=writing_score colormodel=TwoColorRamp;
run; 




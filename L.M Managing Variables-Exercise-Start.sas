/* Managing Variables: Exercise */

/*
Problem 1
Please take a look at the attached real estate listings data and answer the following questions. Delete any variables not used in your analysis, rename the remaining ones for convenience, and save the final data as a CSV file.
- Q: What is the average number of bathrooms? (Hint: See previous lectures)
- A: 2.0638697
- Q: Which property type has the highest average property area? (Hint: See previous lectures)
- A: condo 1555.99
- Q: What is the relationship between property area and listing price? (Hint: See previous lectures)
- A: There is positive correlation, when property area increases Listing Price also increases.
*/
proc import datafile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data1.csv" out=RealEstate replace;
    guessingrows=max;
run;

/* Print data */
proc print data=RealEstate(obs=10);
run;

/* Delete variables */
data RealEstate;
	set RealEstate;
    drop "Neighborhood Rating"n 
    	"Neighborhood Rating"n 
    	"Time on Market (days)"n 
    	"Renovation Status"n;
run;

/* Print data */
proc print data= RealEstate(obs=10);
run;

/* Rename variables */
data RealEstate;
	set RealEstate;
	rename "Property Type"n = Property_Type
    	"Property Area (sqft)"n = Property_Area
    	"Listing Price (000s)"n = Listings_Price
    	"Number of Bathrooms"n = Bathrooms;
run;

/* Print data */
proc print data=RealEstate(obs=10);
run;

/* Convert Property_Area (quantitative variable) to numeric data type */
data RealEstate;
  set RealEstate;
  _temp= input(Property_Area,best32.);
  drop Property_Area;
  rename _temp=Property_Area;
  run;
  
/* Convert Bathrooms (quantitative variable) to numeric data type */  
data RealEstate;
  set RealEstate;
  _temp= input(Bathrooms,best32.);
  drop Bathrooms;
  rename _temp=Bathrooms;
  run;

/* Calculate descriptive statistics */
proc means data=RealEstate;
run;

/* Calculate descriptive statistics of Property Area (quantitative variable) by Property

-Type (categorical variable) */
proc means data=RealEstate;
   class Property_Type;
   var Property_Area;
run;

/* Calculate correlation coefficient between Property_Area and Listig_Price (2 quantitative variables) */
proc corr data=RealEstate;
  var Property_Area Listings_Price;
run;

/* Plot Property_Area and Listing_Price (2 quantitative variables) */
proc sgplot data=RealEstate;
  scatter x=Property_Area y=Listings_Price;
run;

/* Save data as CSV file */
proc export data=RealEstate outfile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data1-Final.csv" replace;
run;


/*
Problem 2
Please take a look at the attached online learning platform data and answer the following questions. Delete any variables not used in your analysis, rename the remaining ones for convenience, and save the final data as a CSV file.
- Q: What is the average course rating? (Hint: See previous lectures)
- A: 3.4823589
- Q: Which course category has the highest average completion rate? (Hint: See previous lectures)
- A: Finance 64.9586730
- Q: What is the relationship between instructor experience and course duration? (Hint: See previous lectures)
- A: There is no significant relationship between Instructor Experience and Course Duration
*/
proc import datafile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data2.csv" out=Learning replace;
    guessingrows=max;
run;

/* Print data */
proc print data=Learning(obs=10);
run;

/* Delete variables */
data Learning;
	set Learning;
    drop "Enrollment Type"n 
    	"Instructor Level"n 
    	"Platform Name"n;
    	
run;

/* Rename variables */
data Learning;
	set Learning;
	rename "Course Category"n = Course_Category
    	"Completion Rate"n = Completion_Rate
    	"Course Rating"n = Course_Rating
    	"Instructor Experience (Years)"n = Instructor_Experience
    	"Course Duration (Hours)"n= Course_Duration;
run;

/* Convert Completion_Rate (quantitative variable) to numeric data type */
data Learning;
  set Learning;
  _temp= input(Completion_Rate,best32.);
  drop Completion_Rate;
  rename _temp=Completion_Rate;
  run;
  
/* Convert Course_Rating (quantitative variable) to numeric data type */  
data Learning;
  set Learning;
  _temp= input(Course_Rating,best32.);
  drop Course_Rating;
  rename _temp=Course_Rating;
  run;  

/* Print data */
proc print data=Learning(obs=10);
run;


/* Calculate descriptive statistics */
proc means data=Learning;
run;

/* Calculate descriptive statistics of Completion Rate (quantitative variable) by Course Category (categorical variable) */
proc means data=Learning;
   class Course_Category;
   var Completion_Rate;
run;

/* Calculate correlation coefficient between Instructor_Experience and Course_Duration (2 quantitative variables) */
proc corr data=Learning;
  var Instructor_Experience Course_Duration;
run;

/* Plot Instructor_Experience and Course_Duration (2 quantitative variables) */
proc sgplot data=Learning;
  scatter x=Instructor_Experience y=Course_Duration;
run;

/* Save data as CSV file */
proc export data=Learning outfile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data2-Final.csv" replace;
run;



/*
Problem 3
Please take a look at the attached event planning data and answer the following questions. Delete any variables not used in your analysis, rename the remaining ones for convenience, and save the final data as a CSV file.
- Q: What is the average attendee satisfaction? (Hint: See previous lectures)
- A: 3.9927555
- Q: Which location size has the highest average attendee capacity (Hint: See previous lectures)
- A: Extra Large 300.6822430
- Q: What is the relationship between total ticket sales and ticket price? (Hint: See previous lectures)
- A:There is a positive correlation, when ticket price increase, Total ticket sales increase
*/
proc import datafile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data3.csv" out=Event replace;
    guessingrows=max;
run;

/* Print data */
proc print data=Event(obs=10);
run;

/* Delete variables */
data Event;
	set Event;
    drop "Event Type"n 
    	"Ticket Type"n
    	"Marketing Channel"n;   	
run;

/* Rename variables */
data Event;
	set Event;
	rename "Location Size"n = Location_Size
    	"Attendee Capacity"n = Attendee_Capacity
    	"Ticket Price"n = Ticket_Price	
    	"Total Ticket Sales"n =Ticket_Sales	
    	"Avg Attendee Satisfaction"n= AvgAttendee_Satisfaction;
run;

/* Print data */
proc print data=Event(obs=10);
run;

/* Convert Ticket_Price (quantitative variable) to numeric data type */
data Event;
  set Event;
  _temp= input(Ticket_Price,best32.);
  drop Ticket_Price;
  rename _temp=Ticket_Price;
  run;
  
/* Convert AvgAttendee_Satisfaction (quantitative variable) to numeric data type */  
data Event;
  set Event;
  _temp= input(AvgAttendee_Satisfaction,best32.);
  drop AvgAttendee_Satisfaction;
  rename _temp=AvgAttendee_Satisfaction;
  run;  

/* Calculate descriptive statistics */
proc means data=Event;
run;

/* Calculate descriptive statistics of Attendee_Capacity (quantitative variable) by Location_Size (categorical variable) */
proc means data=Event;
   class Location_Size;
   var Attendee_Capacity;
run;

/* Calculate correlation coefficient between Ticket Sales and Ticket Price (2 quantitative variables) */
proc corr data=Event;
  var Ticket_Sales  Ticket_Price;
run;

/* Plot Ticket_Sales and Ticket_Price (2 quantitative variables) */
proc sgplot data=Event;
  scatter x=Ticket_Sales y=Ticket_Price;
run;

/* Save data as CSV file */
proc export data=Event outfile="/home/u63994267/Managing variable/Managing Variables-Exercise-Data3-Final.csv" replace;
run;

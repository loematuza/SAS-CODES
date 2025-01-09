/* Bivariate Analysis: Exercise */

/*
Problem 1

Please take a look at the attached hotel bookings data.
- Q: Explore the distribution of room types across different booking sources. What is the most frequently booked room type for each booking source?
- A: The single room is the most frequently booked room type across all Booking Sources
- Q: Examine the stay duration across different booking sources. Which booking source has the longest  stay duration, on average?
- A: Agency
- Q: Investigate how stay duration correlates with its cancellation rate. Do you observe a connection between these two variables?
- A: As stay duration increases cancellation rate decreases
- Q: What is the average cancellation rate? (Hint: See previous lectures.)
- A: 0.1218806
- Q: Which room type is least frequent? (Hint: See previous lectures.)
- A:Suite
*/
proc import datafile="/home/u63994267/Bivariate/Bivariate Analysis-Exercise-Data1.csv" out=hotel replace;
  guessingrows=max;
run;

/* Print data */
proc print data=hotel (obs=10);
run;

/* Calculate frequencies for RoomTypes by BookingSources (2 categorical variables) */
proc freq data=hotel order=freq;
   tables RoomType*BookingSource /norow nocol nopercent;
run;


/* Calculate descriptive statistics of StayDuration (quantitative variable) by BookingSource (categorical variable) */
proc means data=hotel;
   class BookingSource;
   var StayDuration;
run;

/* Plot StayDuration (quantitative variable) by BookingSource (categorical variable) */
proc sgplot data= hotel;
   vbox StayDuration / category=BookingSource;
run;

/* Calculate correlation coefficient between StayDuration and CancellationRate (2 quantitative variables) */
proc corr data=hotel;
  var StayDuration CancellationRate;
run;

/* Plot StayDuration and CancellationRate (2 quantitative variables) */
proc sgplot data=hotel;
  scatter x=StayDuration y=CancellationRate;
run;

/* Calculate descriptive statistics */
proc means data=hotel n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=hotel order=freq;
  tables BookingSource  Roomtype /norow nocol nopercent;
run;

/*
Problem 2

Please take a look at the attached restaurant operations data.
- Q: Explore the distribution of cuisine types across different meal times. What is the most frequently ordered cuisine type for each meal time?
- A: Italian
- Q: Examine the average order value across different meal times. Which meal time has the highest average order value?
- A: Dinner
- Q: Investigate how the table turnover rate correlates with the average order value. Do you observe a connection between these two variables?
- A: As the table turnover rate increases the Average Order Value decreases
- Q: What is the average table turnover rate? (Hint: See previous lectures.)
- A: 1.0017946
- Q: Which cuisine type is least frequent? (Hint: See previous lectures.)
- A: Japanese
*/
proc import datafile="/home/u63994267/Bivariate/Bivariate Analysis-Exercise-Data2.csv" out=restaurant replace;
  guessingrows=max;
run;

/* Print data */
proc print data=restaurant (obs=10);
run;

/* Calculate frequencies for CuisineType by MealTime (2 categorical variables) */
proc freq data=restaurant order=freq;
   tables CuisineType*MealTime /norow nocol nopercent;
run;

/* Calculate descriptive statistics of AvgOrderValue (quantitative variable) by MealTime (categorical variable) */
proc means data=restaurant;
   class MealTime;
   var AvgOrderValue;
run;

/* Calculate correlation coefficient between TableTurnoverRate and AvgOrderValue (2 quantitative variables) */
proc corr data=restaurant;
  var TableTurnoverRate AvgOrderValue;
run;

/* Plot TableTurnoverRate and AvgOrderValue (2 quantitative variables) */
proc sgplot data=restaurant;
  scatter x=TableTurnoverRate y=AvgOrderValue;
run;

/* Calculate descriptive statistics */
proc means data=restaurant n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=restaurant order=freq;
  tables MealTime  CuisineType /norow nocol nopercent;
run;


/*
Problem 3
Please take a look at the attached ticket sales data.
- Q: Explore the distribution of event types across different ticket purchase timings. What is the most frequently attended event type for each purchase timing?
- A: Concert
- Q: Examine the average ticket price across different ticket purchase timings. Which purchase timing has the highest average ticket price?
- A: Last-minute
- Q: Investigate how ticket price correlates with sales volume. Do you observe a connection between these two variables?
- A: As ticket price increases sales volume decreases
- Q: What is the average sales volume? (Hint: See previous lectures.)
- A: 4346.42
- Q: Which event type is least frequent? (Hint: See previous lectures.)
- A: Sports
*/

proc import datafile="/home/u63994267/Bivariate/Bivariate Analysis-Exercise-Data3.csv" out=ticket replace;
  guessingrows=max;
run;

/* Print data */
proc print data=ticket (obs=10);
run;

/* Calculate frequencies for EventType by TicketPurchaseTiming (2 categorical variables) */
proc freq data=ticket order=freq;
   tables EventType*TicketPurchaseTiming /norow nocol nopercent;
run;

/* Calculate descriptive statistics of TicketPrice (quantitative variable) by TicketPurchaseTiming (categorical variable) */
proc means data=ticket;
   class TicketPurchaseTiming;
   var TicketPrice;
run;

/* Calculate correlation coefficient between TicketPrice and SalesVolume (2 quantitative variables) */
proc corr data=ticket;
  var TicketPrice SalesVolume;
run;

/* Plot TicketPrice and SalesVolume (2 quantitative variables) */
proc sgplot data=ticket;
  scatter x=SalesVolume y=TicketPrice;
run;

/* Calculate descriptive statistics */
proc means data=ticket n nmiss mean std min median max;
run;

/*Calculate frequencies for categorical variables*/
proc freq data=ticket order=freq;
  tables TicketPurchaseTiming  EventType /norow nocol nopercent;
run;


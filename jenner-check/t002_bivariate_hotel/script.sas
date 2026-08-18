/* Bivariate Analysis: Exercise (Problem 1 - hotel bookings data) */
/* Adapted from "Bivariate Analysis-Exercise-Start (1).sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path); here the same columns (RoomType, BookingSource, StayDuration,
   CancellationRate) are supplied inline via datalines since the runner uploads
   script text only, not sibling data files. Logic and PROC options are otherwise
   unchanged from the original. */

data hotel;
  length RoomType $10 BookingSource $10;
  input RoomType $ BookingSource $ StayDuration CancellationRate;
  datalines;
Single Agency 6 0.05
Single Agency 7 0.04
Single Direct 3 0.15
Single Direct 2 0.20
Single Online 4 0.10
Single Online 3 0.12
Double Agency 5 0.06
Double Direct 2 0.22
Double Online 3 0.11
Double Online 4 0.09
Deluxe Agency 8 0.03
Deluxe Direct 3 0.18
Deluxe Online 4 0.10
Twin Agency 6 0.05
Twin Direct 2 0.25
Twin Online 3 0.13
Single Agency 9 0.02
Single Online 2 0.21
Double Agency 7 0.04
Suite Agency 10 0.01
;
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

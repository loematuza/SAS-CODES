/* Managing Variables: Exercise (Problem 1 - real estate listings data) */
/* Adapted from "L.M Managing Variables-Exercise-Start.sas" in loematuza/SAS-CODES.
   Original loaded via proc import datafile="/home/u63994267/..." (a hardcoded local
   path) with raw CSV headers containing spaces. Here the same name-literal columns
   are built inline via datalines instead, since the runner uploads script text
   only, not sibling data files; the closing proc export is redirected to a
   relative work-directory path instead of the original's hardcoded output path.
   The drop/rename/convert/means/corr/sgplot logic in between is unchanged. */

data RealEstate;
  length "Property Type"n $12 "Neighborhood Rating"n $8 "Time on Market (days)"n 8
         "Renovation Status"n $10 "Property Area (sqft)"n $8 "Listing Price (000s)"n 8
         "Number of Bathrooms"n $4;
  input "Property Type"n $ "Neighborhood Rating"n $ "Time on Market (days)"n
        "Renovation Status"n $ "Property Area (sqft)"n $ "Listing Price (000s)"n
        "Number of Bathrooms"n $;
  datalines;
condo 4 30 renovated 950 210 2
house 3 45 original 1800 320 3
condo 5 20 renovated 1100 240 2
townhouse 4 60 original 1400 280 3
house 2 90 original 2200 410 4
condo 3 15 renovated 900 200 1
house 5 25 renovated 2600 520 4
townhouse 3 50 original 1500 300 2
condo 4 35 renovated 1050 230 2
house 4 40 renovated 2000 380 3
townhouse 2 70 original 1350 260 2
condo 5 10 renovated 1200 260 2
house 3 55 original 2100 390 3
townhouse 4 45 renovated 1450 290 2
condo 3 25 renovated 980 215 1
house 4 30 renovated 2400 470 4
townhouse 3 65 original 1300 250 2
condo 4 20 renovated 1150 250 2
house 5 15 renovated 2700 540 4
condo 3 40 original 1000 220 1
;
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
proc export data=RealEstate outfile="RealEstate-Final.csv" replace;
run;

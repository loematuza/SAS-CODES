/* Recoding Data: Exercise */

/*
Problem 1
Please ensure that all variables are properly encoded in the attached rental car data. Nominal variables should be encoded as text strings and ordinal variables should be encoded as numeric values. Note the following value mappings:
- Car Type: 1=Compact, 2=SUV, 3=Sedan, 4=Truck
- Customer Satisfaction: 1=Very Dissatisfied, 2=Dissatisfied, 3=Neutral, 4=Satisfied, 5=Very Satisfied
- Fuel Efficency Rating: 1=Very Poor, 2=Poor, 3=Average, 4=Good, 5=Excellent
- Rental Location: 1=Downtown, 2=Airport, 3=Suburb
- Rental Purpose: 1=Business, 2=Leisure, 3=Relocation, 4=Emergency, 5=Other
- Vehicle Condition: 1=Poor, 2=Fair, 3=Good, 4=Very Good, 5=Excellent

Afterwards, please answer the following questions: (Hint: See previous lectures)
- Q: What is the average customer satisfaction?
- A: 3.6830491
- Q: Which rental purpose has the highest average rental cost?
- A: Leisure 666.3766341
- Q: Which rental location has the highest average vehicle condition rating?
- A: Suburb 3.3500000
- Q: Which car type has the highest average fuel efficiency rating?
- A: SUV 3.3746835
*/
proc import datafile="/home/u63994267/08- Recording data/Recoding Data-Exercise-Data1.csv" out=rental replace;
    guessingrows=max;
run;

/* Print data */
proc print data=rental(obs=10);
run;


/* Rename variables */
data rental;
	set rental;
	rename "Rental Location"n  = Rental_Location
    	   "Car Type"n = Car_Type           
    	   "Customer Satisfaction"n = Customer_Satisfaction
    	   "Distance Driven Miles"n= Distance_Driven
    	   "Rental Cost USD"n= Rental_Cost
    	   "Vehicle Condition Rating"n= Vehicle_Condition
    	   "Rental Purpose"n=Rental_Purpose
    	   "Fuel Efficiency Rating"n= Fuel_Efficiency;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Recode Rental location (nominal variable) as text strings */
data rental;
    set rental;
    length _temp $50;
    if Rental_Location = 1 then _temp = "Downtown";
    else if Rental_Location = 2 then _temp = "Airport";
    else if Rental_Location = 3 then _temp = "Suburb";
    drop Rental_Location;
    rename _temp=Rental_Location;
run;

/* Print data */
proc print data=rental(obs=10);
run; 

/* Recode Rental_Purpose (nominal variable) as text strings */
data rental;
    set rental;
    length _temp $50;
    if Rental_Purpose = 1 then _temp = "Business";
    else if Rental_Purpose = 2 then _temp = "Leisure";
    else if Rental_Purpose = 3 then _temp = "Relocation";
    else if Rental_Purpose = 4 then _temp = "Emergency";
     else if Rental_Purpose = 5 then _temp = "Other";
    drop Rental_Purpose;
    rename _temp=Rental_Purpose;
run;

/* Print data */
proc print data=rental(obs=10);
run; 

/* Recode Customer_Satisfaction (ordinal variable) as numeric values in inherent order */
data rental;
    set rental;
    if Customer_Satisfaction = "Very Dissatisfied" then _temp = 1;
    else if Customer_Satisfaction = "Dissatisfied" then _temp = 2;
    else if Customer_Satisfaction = "Neutral" then _temp = 3;
    else if Customer_Satisfaction = "Satisfied" then _temp = 4;
    else if Customer_Satisfaction = "Very Satisfied" then _temp = 5;
    drop Customer_Satisfaction;
    rename _temp=Customer_Satisfaction;
run;

/* Print data */
proc print data=rental(obs=10);
run; 

/* Recode Fuel_Efficiency (ordinal variable) as numeric values in inherent order */
data rental;
    set rental;
    if Fuel_Efficiency = "Very Poor" then _temp = 1;
    else if Fuel_Efficiency = "Poor" then _temp = 2;
    else if Fuel_Efficiency = "Average" then _temp = 3;
    else if Fuel_Efficiency = "Good" then _temp = 4;
    else if Fuel_Efficiency = "Excellent" then _temp = 5;
    drop Fuel_Efficiency;
    rename _temp=Fuel_Efficiency;
run;

/* Print data */
proc print data=rental(obs=10);
run;

/* Calculate descriptive statistics */
proc means data=rental;
run;

/* Convert Rental_Cost (quantitative variable) to numeric data type */  
data rental;
  set rental;
  _temp= input(Rental_Cost,best32.);
  drop Rental_Cost;
  rename _temp=Rental_Cost;
  run;
  
/* Calculate descriptive statistics of Rental_Cost (quantitative variable) by BookingSource (categorical variable) */
proc means data=rental;
   class Rental_Purpose;
   var Rental_Cost;
run;

/* Calculate descriptive statistics of Vehicle_Condition (quantitative variable) by Rental_Location	 (categorical variable) */
proc means data=rental;
   class Rental_Location;
   var Vehicle_Condition;
run;

/* Calculate descriptive statistics of Car_Type (quantitative variable) by Fuel_Efficiency	 (categorical variable) */
proc means data=rental;
   class Car_Type;
   var Fuel_Efficiency;
run;
/*
Problem 2
Please ensure that all variables are properly encoded in the attached rental car data. Nominal variables should be encoded as text strings and ordinal variables should be encoded as numeric values. Note the following value mappings:
- Building Type: 1=Commercial, 2=Industrial, 3=Residential
- Region: 1=North, 2=South, 3=East, 4=West
- Energy Source: 1=Electricity, 2=Natural Gas, 3=Solar
- Occupancy Rate: 1=Low, 2=Moderate, 3=High
- Energy Efficiency: 1=Poor, 2=Average, 3=Good, 4=Excellent
- Maintenance Level: 1=Low, 2=Medium, 3=High

Afterwards, please answer the following questions: (Hint: See previous lectures)
- Q: What is the average cost per kWh? 
- A: 0.1522244
- Q: Which building type has the highest average occupancy rate?
- A: Residential 2.0140845	
- Q: Which region has the highest average monthly consumption?
- A: South 14880.34
- Q: Which energy source has the highest average maintenance level?
- A: Electricity 2.0762463	
*/
proc import datafile="/home/u63994267/08- Recording data/Recoding Data-Exercise-Data2.csv" out=carrental replace;
    guessingrows=max;
run;

/* Print data */
proc print data=carrental(obs=10);
run;

/* Rename variables */
data carrental;
	set carrental;
	rename "Building Type"n  = Building_Type
    	   "Region"n = Region           
    	   "Energy Source"n = Energy_Source
    	   "Occupancy Rate"n= Occupancy_Rate
    	   "Energy Efficiency"n= Energy_Efficiency	
    	   "Maintenance Level"n= Maintenance_Level	
    	   "Monthly Consumption (kWh)"n=Monthly_Consumption
    	   "Peak Usage Hours"n= Peak_Usage
    	   "Cost per kWh"n =Cost;
run;

/* Print data */
proc print data=carrental(obs=10);
run;

/* Recode Region (nominal variable) as text strings */
data carrental;
    set carrental;
    length _temp $50;
    if Region = 1 then _temp = "North";
    else if Region = 2 then _temp = "South";
    else if Region = 3 then _temp = "East";
    else if Region = 4 then _temp = "West";
    drop Region;
    rename _temp=Region;
run;

/* Recode Energy_Source (nominal variable) as text strings */
data carrental;
    set carrental;
    length _temp $50;
    if Energy_Source = 1 then _temp = "Electricity";
    else if Energy_Source = 2 then _temp = "Natural Gas";
    else if Energy_Source = 3 then _temp = "Solar";
    drop Energy_Source;
    rename _temp=Energy_Source;
run;
/* Recode Occupancy_Rate (ordinal variable) as numeric values in inherent order */
data carrental;
    set carrental;
    if Occupancy_Rate = "Low" then _temp = 1;
    else if Occupancy_Rate = "Moderate" then _temp = 2;
    else if Occupancy_Rate = "High" then _temp = 3;
    drop Occupancy_Rate;
    rename _temp=Occupancy_Rate;
run;

/* Recode Maintenance_Level (ordinal variable) as numeric values in inherent order */
data carrental;
    set carrental;
    if Maintenance_Level = "Low" then _temp = 1;
    else if Maintenance_Level = "Medium" then _temp = 2;
    else if Maintenance_Level = "High" then _temp = 3;
    drop Maintenance_Level;
    rename _temp=Maintenance_Level;
run;

/* Print data */
proc print data=carrental(obs=10);
run;

/* Convert Cost (quantitative variable) to numeric data type */  
data carrental;
  set carrental;
  _temp= input(Cost,best32.);
  drop Cost;
  rename _temp=Cost;
  run;

/* Convert Maintenance_Level (quantitative variable) to numeric data type */  
data carrental;
  set carrental;
  _temp= input(Maintenance_Level,best32.);
  drop Maintenance_Level;
  rename _temp=Maintenance_Level;
  run;

/* Convert Monthly_Consumption  (quantitative variable) to numeric data type */  
data carrental;
  set carrental;
  _temp= input(Monthly_Consumption,best32.);
  drop Monthly_Consumption;
  rename _temp=Monthly_Consumption;
  run;  
  
/* Calculate descriptive statistics */
proc means data=carrental;
run;

/* Calculate descriptive statistics of Occupancy_Rate (quantitative variable) by Building_Type (categorical variable) */
proc means data=carrental;
   class Building_Type;
   var Occupancy_Rate;
run; 

/* Calculate descriptive statistics of Monthly_Consumption (quantitative variable) by Region (categorical variable) */
proc means data=carrental;
   class Region;
   var Monthly_Consumption;
run;

/* Calculate descriptive statistics of Monthly_Consumption (quantitative variable) by Energy_Source (categorical variable) */
proc means data=carrental;
   class Energy_Source;
   var Maintenance_Level;
run;  
/*
Problem 3
Please ensure that all variables are properly encoded in the attached healthcare insurance claims data. Nominal variables should be encoded as text strings and ordinal variables should be encoded as numeric values. Note the following value mappings:
- Claim Status: 1=Approved, 2=Denied, 3=Pending
- Claim Type: 1=Accident, 2=Check-up, 3=Surgery
- Patient Recovery: 1=Poor, 2=Average, 3=Good
- Patient Satisfaction: 1=Poor, 2=Average, 3=Good, 4=Excellent
- Risk Assessment: 1=Low, 2=Medium, 3=High
- Treatment Type: 1=Emergency, 2=Inpatient, 3=Outpatient

Afterwards, please answer the following questions: (Hint: See previous lectures)
- Q: What is the average patient satisfaction? 
- A: 2.5511651
- Q: Which claim type has the highest average claim amount?
- A: Surgery 844.6897792
- Q: Which treatment type has the highest average hospital visits?
- A: Inpatient 2.1272727
- Q: Which claim status has the highest average patient recovery?
- A: There is no claim status that has a higher average recovery, they are all equal.
*/
proc import datafile="/home/u63994267/08- Recording data/Recoding Data-Exercise-Data3.csv" out=healthcare replace;
    guessingrows=max;
run;

/* Print data */
proc print data=healthcare(obs=10);
run;

/* Rename variables */
data healthcare;
	set healthcare;
	rename "Claim Type"n  = Claim_Type
    	   "Treatment Type"n = Treatment_Type	          
    	   "Claim Status"n = Claim_Status
    	   "Risk Assessment"n= Risk_Assessment
    	   "Patient Recovery"n= Patient_Recovery	
    	   "Patient Satisfaction"n= Patient_Satisfaction	
    	   "Claim Amount"n=Claim_Amount	
    	   "Patient Age"n= Patient_Age
    	   "Hospital Visits"n =Hospital_Visits;
run;

/* Print data */
proc print data=healthcare(obs=10);
run;

/* Recode Claim Status (nominal variable) as text strings */
data healthcare;
    set healthcare;
    length _temp $50;
    if Claim_Status = 1 then _temp = "Approved";
    else if Claim_Status = 2 then _temp = "Denied";
    else if Claim_Status = 3 then _temp = "Pending";  
    drop Claim_Status;
    rename _temp=Claim_Status;
run;

/* Recode Claim Type (nominal variable) as text strings */
data healthcare;
    set healthcare;
    if Patient_Recovery = "Poor" then _temp = 1;
    else if Patient_Recovery = "Average" then _temp = 2;
    else if Patient_Recovery = "Good" then _temp = 3;
    drop Patient_Recovery;
    rename _temp = Patient_Recovery;
run;

/* Recode Patient Recovery (ordinal variable) as numeric values in inherent order */
data healthcare;
    set healthcare;
    if Patient_Recovery = "Poor" then _temp = 1;
    else if Patient_Recovery = "Average" then _temp = 2;
    else if Patient_Recovery = "Good" then _temp = 3;
    drop Patient_Recovery;
    rename _temp = Patient_Recovery;
run;

/* Recode Risk_Assessment (ordinal variable) as numeric values in inherent order */
data healthcare;
    set healthcare;
    if Risk_Assessment = "Low" then _temp = 1;
    else if Risk_Assessment = "Medium" then _temp = 2;
    else if Risk_Assessment = "High" then _temp = 3;
    drop Risk_Assessment;
    rename _temp=Risk_Assessment;
run;

/* Recode Patient_Satisfaction (ordinal variable) as numeric values in inherent order */
data healthcare;
    set healthcare;
    if Patient_Satisfaction = "Poor" then _temp = 1;
    else if Patient_Satisfaction= "Average" then _temp = 2;
    else if Patient_Satisfaction= "Good" then _temp = 3;
     else if Patient_Satisfaction= "Excellent" then _temp = 4;
    drop Patient_Satisfaction;
    rename _temp=Patient_Satisfaction;
run;
  
  
proc print data=healthcare(obs=10);
run;

/* Convert Claim_Amount (quantitative variable) to numeric data type */  
data healthcare;
  set healthcare;
  _temp= input(Claim_Amount,best32.);
  drop Claim_Amount;
  rename _temp=Claim_Amount;
  run;

/* Convert Hospital_Visits (quantitative variable) to numeric data type */  
data healthcare;
  set healthcare;
  _temp= input(Hospital_Visits,best32.);
  drop Hospital_Visits;
  rename _temp=Hospital_Visits;
  run;

/* Calculate descriptive statistics */
proc means data=healthcare;
run;

/* Calculate descriptive statistics of Average Claim (quantitative variable) by Claim Type (categorical variable) */
proc means data=healthcare;
   class Claim_Type;
   var Claim_Amount	;
run;

/* Calculate descriptive statistics of Treatment_Type (quantitative variable) by Hospital_Visits (categorical variable) */
proc means data=healthcare;
   class Treatment_Type;
   var Hospital_Visits	;
run;

/* Calculate descriptive statistics of Claim_Status	 (quantitative variable) by Patient_Recovery (categorical variable) */
proc means data=healthcare;
   class Claim_Status;
   var Patient_Recovery;
run;
options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching car_resale_prices.csv column shapes: some rows
   have a clean registered_year, others have it missing so the fallback
   PRX extraction from full_name (which is prefixed with a year) kicks in. */
data carsdata.car;
    length full_name $60 registered_year $10;
    infile datalines dsd delimiter='|';
    input full_name registered_year;
    datalines;
2015 Maruti Suzuki Swift|2015
2018 Hyundai Creta|
2020 Toyota Innova Crysta|2020
2012 Honda City|
2021 Kia Seltos|2021
2016 Ford EcoSport|
2019 Tata Nexon|2019
2014 Mahindra XUV500|
;
run;

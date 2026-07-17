options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching car_resale_prices.csv column shapes: mileage as
   raw "NN.N km/l" strings spanning every bin, plus one missing value. */
data carsdata.car;
    length mileage $12;
    infile datalines dsd delimiter='|';
    input mileage $;
    datalines;
9.2 km/l
12.8 km/l
17.5 km/l
22.1 km/l
28.4 km/l
18.0 km/l
|
;
run;

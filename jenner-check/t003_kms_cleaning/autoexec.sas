options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching car_resale_prices.csv column shapes: kms_driven
   as raw "NN,NNN km" strings spanning several mileage bins. */
data carsdata.car;
    length kms_driven $16;
    infile datalines dsd delimiter='|';
    input kms_driven $;
    datalines;
8,500 km
15,200 km
32,000 km
61,400 km
120,000 km
175,000 km
210,000 km
;
run;

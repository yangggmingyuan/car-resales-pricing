options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching car_resale_prices.csv full_name shape: a leading
   4-digit year, a single-word brand, then a multi-word model -- this is
   the exact shape STEP 5 assumes when it strips the first 5 characters
   and scans the first remaining word as the brand. */
data carsdata.step4_final_deduplicated;
    length full_name $60;
    input full_name & $60.;
    datalines;
2015 MARUTI SUZUKI SWIFT VXI
2018 HYUNDAI CRETA SX
2020 TOYOTA INNOVA CRYSTA ZX
2012 HONDA CITY VTEC
2021 KIA SELTOS HTX PLUS
2016 FORD ECOSPORT TITANIUM
2019 TATA NEXON XZ PLUS
;
run;

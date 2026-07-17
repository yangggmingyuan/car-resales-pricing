options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching the cleaned FINAL_STEP18_REORDERED column set
   used throughout EDA (1).sas: numeric price/year/engine_cc/mileage_km/
   owner_number/power_bhp/seats/mileage_kmpl. */
data carsdata.final_step18_reordered;
    input price year engine_cc mileage_km owner_number power_bhp seats mileage_kmpl;
    datalines;
325000 2015 1197 45000 1 82 5 18.5
860000 2018 1493 32000 1 113 5 17.0
1520000 2020 2393 18000 1 148 7 12.8
210000 2012 1198 61000 2 87 5 17.8
11000000 2021 1493 12000 1 113 5 16.5
545000 2016 1497 38000 1 121 5 17.0
;
run;

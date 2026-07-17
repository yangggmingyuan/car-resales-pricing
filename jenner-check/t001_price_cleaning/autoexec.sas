options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching car_resale_prices.csv column shapes (full_name,
   resale_price as raw strings using comma/Lakh/Cr formats) so the
   original resale_price cleaning logic runs against realistic values. */
data carsdata.car;
    length full_name $60 resale_price $20;
    infile datalines dsd delimiter='|';
    input full_name resale_price;
    datalines;
2015 Maruti Suzuki Swift|3,25,000
2018 Hyundai Creta|8.6 Lakh
2020 Toyota Innova Crysta|15.2 Lakh
2012 Honda City|2,10,000
2021 Kia Seltos|1.1 Cr
2016 Ford EcoSport|5,45,000
2019 Tata Nexon|6.8 Lakh
2014 Mahindra XUV500|4,80,000
2022 Mercedes-Benz GLC|65.0 Lakh
2017 Volkswagen Polo|3,90,000
;
run;

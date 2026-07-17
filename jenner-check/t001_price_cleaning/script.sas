/* Adapted from pre_eda.sas STEP 6 (car-resales-pricing repo):
   Clean and convert resale_price to numeric values.
   Source data replaced with a small mock sample matching the same
   raw string formats (commas, "Lakh", "Cr") seen in car_resale_prices.csv;
   cleaning logic below is unmodified from the original script. */

data carsdata.car_clean1;
    set carsdata.car;

    length resale_price 8;

    if not missing(resale_price) then do;
        temp_price = upcase(strip(translate(resale_price, '', ','))); /* Remove commas and extra spaces */

        if index(temp_price, 'LAKH') > 0 then do;
            temp_val = compress(temp_price, ,'kd');
            resale_price = input(temp_val, best32.) * 100000;
        end;
        else if index(temp_price, 'CR') > 0 then do;
            temp_val = compress(temp_price, ,'kd');
            resale_price = input(temp_val, best32.) * 10000000;
        end;
        else do;
            temp_val = compress(temp_price, ,'kd');
            resale_price = input(temp_val, best32.);
        end;
    end;

    drop temp_price temp_val;
run;

proc print data=carsdata.car_clean1;
    var full_name resale_price;
    title "Cleaned Resale Price (Numeric)";
run;

proc means data=carsdata.car_clean1 n mean median min max std nmiss maxdec=2;
    var resale_price;
    title "Descriptive Statistics for Resale Price";
run;

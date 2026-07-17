/* Adapted from pre_eda.sas STEP 7 (car-resales-pricing repo):
   Extract a clean 4-digit registered_year from either the raw
   registered_year text or, as a fallback, from full_name using a
   compiled PRX regex. Source data replaced with a small mock sample
   matching car_resale_prices.csv's column shapes (self-contained here
   so this script can be run standalone); cleaning logic below is
   unmodified from the original script. */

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

DATA CARSDATA.REGISTERED_CLEAN;
    SET CARSDATA.CAR; /* Load original dataset */

    LENGTH actual_registered_year 8; /* New numeric year column (8 bytes = ~15 digits precision) */

    /* Temporary variables */
    retain year_regex; /* Keep the compiled regex pattern across rows */

    IF _N_ = 1 THEN
        /* Match 4-digit year starting with 19xx or 20xx */
        year_regex = PRXPARSE('/\b(20\d{2}|19\d{2})\b/');

    /* Step A Try extracting year from 'registered_year' */
    IF NOT MISSING(registered_year) THEN DO;
        temp_reg = UPCASE(STRIP(registered_year));
        IF PRXMATCH(year_regex, temp_reg) THEN DO;
            CALL PRXSUBSTR(year_regex, temp_reg, pos, len);
            IF pos > 0 THEN DO;
                numeric_year_str = SUBSTR(temp_reg, pos, len);
                actual_registered_year = INPUT(numeric_year_str, 4.);
            END;
        END;
    END;

    /* Step B: If 'actual_registered_year' still missing, extract year from 'full_name' */
    IF MISSING(actual_registered_year) THEN DO;
        temp_name = UPCASE(STRIP(full_name));
        IF PRXMATCH(year_regex, temp_name) THEN DO;
            CALL PRXSUBSTR(year_regex, temp_name, pos2, len2);
            IF pos2 > 0 THEN DO;
                numeric_year_str2 = SUBSTR(temp_name, pos2, len2);
                actual_registered_year = INPUT(numeric_year_str2, 4.);
            END;
        END;
    END;

    /* Clean up temporary variables */
    DROP temp_reg temp_name pos len numeric_year_str pos2 len2 numeric_year_str2 year_regex;
RUN;

proc print data=CARSDATA.REGISTERED_CLEAN;
    var full_name registered_year actual_registered_year;
    title "Registered Year Extracted via PRX Regex";
run;

proc freq data=CARSDATA.REGISTERED_CLEAN;
    tables actual_registered_year / nocum nopercent;
    title "Frequency of Extracted Registered Years";
run;

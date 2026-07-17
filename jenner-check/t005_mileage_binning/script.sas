/* Adapted from pre_eda.sas STEP 15 (car-resales-pricing repo):
   Clean the mileage column ("18.5 km/l" style strings) via prxchange,
   preserving the decimal point (unlike the engine_capacity cleaner
   elsewhere in the same file, which strips it), then bin into ranges.
   Source data replaced with a small mock sample; logic below is
   unmodified. */

data carsdata.mileage_clean;
    set carsdata.car;

    length mileage_numeric 8 status $10;

    if not missing(mileage) then do;
        /* Keep digits and decimal point only */
        cleaned_mileage = prxchange('s/[^0-9.]//', -1, mileage);
        mileage_numeric = input(cleaned_mileage, best32.);
        status = 'Valid';
    end;
    else do;
        mileage_numeric = .;
        status = 'Missing';
    end;

    drop cleaned_mileage;
run;

/* Descriptive statistics */
proc means data=carsdata.mileage_clean n mean median min max std nmiss;
    var mileage_numeric;
    title "Descriptive Statistics for Mileage";
run;

/* Bin mileage into ranges with proper ordering */
data carsdata.mileage_binned;
    set carsdata.mileage_clean;

    length mileage_bin $20;
    length sort_order 8;

    if not missing(mileage_numeric) then do;
        if mileage_numeric < 10 then do;
            mileage_bin = '< 10 km/l'; sort_order = 1;
        end;
        else if mileage_numeric < 15 then do;
            mileage_bin = '10-14.9 km/l'; sort_order = 2;
        end;
        else if mileage_numeric < 20 then do;
            mileage_bin = '15-19.9 km/l'; sort_order = 3;
        end;
        else if mileage_numeric < 25 then do;
            mileage_bin = '20-24.9 km/l'; sort_order = 4;
        end;
        else do;
            mileage_bin = '> 25+ km/l'; sort_order = 5;
        end;
    end;
    else do;
        mileage_bin = 'Missing'; sort_order = 6;
    end;
run;

/* Create summary data for the chart */
proc sql;
    create table carsdata.mileage_summary as
    select
        mileage_bin,
        sort_order,
        count(*) as car_count
    from carsdata.mileage_binned
    group by mileage_bin, sort_order
    order by sort_order;
quit;

proc print data=carsdata.mileage_summary;
    title "Mileage Distribution Summary";
run;

/* Adapted from pre_eda.sas STEP 11 (car-resales-pricing repo):
   Strip non-digit characters from kms_driven ("45,000 km" style
   strings) via prxchange, convert to numeric, then bin into mileage
   ranges. Source data replaced with a small mock sample; logic below
   is unmodified. */

data carsdata.kms_clean;
    set carsdata.car;

    length kms_numeric 8;

    /* Step 1: Remove all non-digit characters */
    cleaned_kms = prxchange('s/[^0-9]//o', -1, kms_driven);

    /* Step 2: Convert to numeric if cleaned value is not missing */
    if not missing(cleaned_kms) then
        kms_numeric = input(cleaned_kms, best32.);
    else
        kms_numeric = .;

    drop cleaned_kms;
run;

/*Descriptive Statistics*/
proc means data=carsdata.kms_clean n mean median min max std nmiss;
    var kms_numeric;
    title "Descriptive Statistics for KMS Driven";
run;

/* Binning */
data carsdata.kms_binned;
    set carsdata.kms_clean;

    length kms_range $20;
    length sort_order 8;

    if not missing(kms_numeric) then do;
        if kms_numeric < 10000 then do;
            kms_range = '< 10,000'; sort_order = 1;
        end;
        else if kms_numeric < 20000 then do;
            kms_range = '10,000-19,999'; sort_order = 2;
        end;
        else if kms_numeric < 50000 then do;
            kms_range = '20,000-49,999'; sort_order = 3;
        end;
        else if kms_numeric < 100000 then do;
            kms_range = '50,000-99,999'; sort_order = 4;
        end;
        else if kms_numeric < 150000 then do;
            kms_range = '100,000-149,999'; sort_order = 5;
        end;
        else if kms_numeric < 200000 then do;
            kms_range = '150,000-199,999'; sort_order = 6;
        end;
        else do;
            kms_range = '200,000 and above'; sort_order = 7;
        end;
    end;
    else do;
        kms_range = 'Missing'; sort_order = 8;
    end;
run;

/* Summary Table */
proc sql;
    create table carsdata.kms_summary as
    select sort_order, kms_range, count(*) as car_count
    from carsdata.kms_binned
    group by sort_order, kms_range
    order by sort_order;
quit;

proc print data=carsdata.kms_summary;
    title "KMS Driven Distribution Summary";
run;

/* Adapted from "pre-processing techniques.sas" STEP 5 (car-resales-pricing
   repo): strip the leading year off full_name, propcase it, then split
   into brand and model via SCAN/SUBSTR. Source data replaced with a
   small mock sample; logic below is unmodified. */

/* Step 5A: Remove 4-digit year prefix from full_name and convert to proper case */
data carsdata.step5_cleaned_fullname;
    set carsdata.step4_final_deduplicated;

    /* Remove year prefix (first 5 characters including space) */
    full_name = strip(substr(full_name, 6));

    /* Convert to proper case for better formatting */
    full_name = propcase(full_name);
run;

proc print data=carsdata.step5_cleaned_fullname;
    var full_name;
    title "STEP 5A: Full Name Without Year Prefix and Proper Case";
run;

/* Step 5B: Split cleaned full_name into brand and model */
data carsdata.step5_fullname_split;
    set carsdata.step5_cleaned_fullname;

    /* First word is the brand */
    brand = scan(full_name, 1, ' ');

    /* Remaining part is the model */
    model = substr(full_name, length(brand) + 2); /* +2 skips the space after brand */
run;

proc print data=carsdata.step5_fullname_split;
    var full_name brand model;
    title "STEP 5B: Brand and Model Extracted from Full Name";
run;

proc freq data=carsdata.step5_fullname_split;
    tables brand / nocum nopercent;
    title "Brand Frequency";
run;

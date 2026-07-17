/* Adapted from "EDA (1).sas" section 2 (car-resales-pricing repo):
   Draw a simple random sample with PROC SURVEYSELECT (seeded for
   reproducibility) from the cleaned dataset, then run descriptive
   statistics on the numeric columns. Source data replaced with a
   small mock sample matching the post-cleaning column set
   (FINAL_STEP18_REORDERED); logic below is unmodified except for
   sampsize, scaled down to fit the mock data. */

/* Step 1: Simple Random Sampling */
proc surveyselect data=carsdata.final_step18_reordered
    out=cars_sample
    method=srs             /* Simple Random Sampling */
    sampsize=6             /* Sample size (scaled to bundle's mock rows) */
    seed=123;              /* Fixed seed for reproducibility */
run;

/* Step 2: Descriptive Statistics on the Sample */
proc means data=cars_sample
    mean median std var min max p25 p75 maxdec=2;
    var
        price year engine_cc mileage_km owner_number
        power_bhp seats mileage_kmpl;
    title "Descriptive Statistics for Sampled Observations";
run;

proc print data=cars_sample;
    title "Sampled Rows";
run;

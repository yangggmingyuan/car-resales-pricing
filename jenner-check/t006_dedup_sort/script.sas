/* Adapted from "pre-processing techniques.sas" STEP 1 + STEP 2
   (car-resales-pricing repo): drop the stray import column VAR1, then
   remove exact duplicate rows with PROC SORT NODUPRECS BY _ALL_,
   capturing the duplicates separately via DUPOUT=. Source data
   replaced with a small mock sample; logic below is unmodified. */

data carsdata.cleaned_step1_dropped_var1;
    set carsdata.raw_import_base;
    drop VAR1;
run;

proc print data=carsdata.cleaned_step1_dropped_var1;
    title "STEP 1: Dataset After Dropping VAR1 Column";
run;

proc sort data=carsdata.cleaned_step1_dropped_var1
          noduprecs
          out=carsdata.cleaned_step2_no_duplicates
          dupout=carsdata.cleaned_step2_duplicates_only;
    by _all_;
run;

proc print data=carsdata.cleaned_step2_duplicates_only;
    title "STEP 2: Duplicate Rows Removed";
run;

proc print data=carsdata.cleaned_step2_no_duplicates;
    title "STEP 2: Unique Records Only";
run;

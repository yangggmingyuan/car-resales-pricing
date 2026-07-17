options obs=100; /* cap input rows for the captured run */

libname carsdata "./input";

/* Mock sample matching the raw import shape: PROC IMPORT's default first
   column name (VAR1) plus a couple of real fields, including one exact
   duplicate row so PROC SORT NODUPRECS / DUPOUT= has something to catch. */
data carsdata.raw_import_base;
    length VAR1 8 full_name $40 city $20;
    infile datalines dsd delimiter='|';
    input VAR1 full_name $ city $;
    datalines;
1|2015 Maruti Suzuki Swift|Mumbai
2|2018 Hyundai Creta|Delhi
3|2015 Maruti Suzuki Swift|Mumbai
4|2020 Toyota Innova Crysta|Bangalore
5|2012 Honda City|Chennai
;
run;

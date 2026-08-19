/* Derived from "Final Projects (2).sas" (AbserdTheTurkey/Stat3120), lines
   145-175. The original labels the PROC RANK output into LOW/MED/HIGH
   buckets for both GovEdExpendPerGDP and CompletionRateUpperSec, sorts by
   the expenditure bucket, then draws a clustered vertical bar chart of
   completion-rate bucket counts grouped by expenditure bucket. The DATA
   step and PROC SGPLOT below are unmodified from the source; the input is
   a small inline sample of pre-bucketed labels in the same shape the
   original's PROC RANK step would have produced. */

data finstats_chi;
	length ExpCatLabel CompCatLabel $5;
	input ExpCatLabel $ CompCatLabel $;
	datalines;
LOW LOW
LOW LOW
LOW MED
LOW HIGH
MED LOW
MED MED
MED MED
MED HIGH
MED HIGH
HIGH MED
HIGH HIGH
HIGH HIGH
HIGH HIGH
;
run;

proc sort data=finstats_chi; by ExpCatLabel; run;

title;
proc sgplot data=finstats_chi;
   vbar ExpCatLabel /
        group           = CompCatLabel
        groupdisplay    = cluster;
   xaxis discreteorder=data;
quit;
title;

/* Derived from "Final Projects (2).sas" (AbserdTheTurkey/Stat3120), lines
   127-184 (the "Chi Code" section). The original selects
   GovEdExpendPerGDP / CompletionRateUpperSec, buckets each into three
   PROC RANK groups (low/med/high), labels the groups, and runs a PROC FREQ
   chi-square test of association between the two categorical variables
   with a custom PROC FORMAT. All of that pipeline is unmodified from the
   source below; only the country-level input is a small inline sample in
   the same two-column shape. (One terminator was normalized: the source
   closes PROC RANK with QUIT; this bundle uses RUN;, PROC RANK's
   documented terminator, since it is not a RUN-group/interactive
   procedure -- see meta.json for the anomaly this surfaced.) */

data finstats_chi;
	input "Country name"n $ GovEdExpendPerGDP CompletionRateUpperSec;
	datalines;
Afghanistan 3.2 41.0
Albania 3.9 68.4
Australia 5.3 91.2
Bangladesh 2.0 38.5
Belgium 6.4 88.0
Brazil 5.9 72.3
Canada 5.3 90.1
Denmark 7.6 92.4
Ethiopia 4.7 22.1
Finland 6.8 93.6
Germany 4.9 85.7
India 3.8 55.9
Japan 3.4 96.0
Kenya 5.3 48.2
Mexico 4.3 63.0
Nigeria 1.7 29.4
Norway 7.9 91.8
Peru 3.9 74.5
Poland 4.6 80.2
Vietnam 4.2 76.6
;
run;

proc rank data = finstats_chi
          out  = finstats_chi
          groups = 3
          ties   = low;
   var   GovEdExpendPerGDP
         CompletionRateUpperSec;
   ranks ExpCat               /* 0 = LOW, 1 = MED, 2 = HIGH   */
         CompCat;
run;

data finstats_chi;
    set finstats_chi;
    length ExpCatLabel CompCatLabel $5;

    if ExpCat = 0 then ExpCatLabel = 'LOW';
    else if ExpCat = 1 then ExpCatLabel = 'MED';
    else                 ExpCatLabel = 'HIGH';

    if CompCat = 0 then CompCatLabel = 'LOW';
    else if CompCat = 1 then CompCatLabel = 'MED';
    else                 CompCatLabel = 'HIGH';
run;

proc format;
   value ExpFmt  0 = 'LOW'
                 1 = 'MED'
                 2 = 'HIGH';
run;

proc sort data=finstats_chi; by ExpCat; run;

proc freq data = finstats_chi order=internal;
   tables ExpCat * CompCat /
          chisq expected cellchi2 norow nocol nopercent;
   format ExpCat  ExpFmt.
          CompCat ExpFmt.;
run;

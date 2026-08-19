/* Derived from "Final Projects (2).sas" (AbserdTheTurkey/Stat3120), lines 22-46.
   The original filters an imported World Bank EdStats workbook down to a
   fixed list of education indicators, then profiles the result with
   PROC FREQ (by indicator, by country) and PROC MEANS NMISS. That filter
   step and the two summaries below are unmodified from the source script;
   only the input is replaced with a small inline sample matching the
   original column layout ("indicator name"n, "Country name"n, values by
   year) so the bundle is self-contained. */

data goodstats;
	infile datalines dlm='|' dsd;
	length "Country name"n $30 "indicator name"n $90;
	input "Country name"n :$30. "indicator name"n :$90. Y2018 Y2019;
	datalines;
Afghanistan|Literacy rate, population 25-64 years, both sexes (%)|32.5|33.1
Albania|Literacy rate, population 25-64 years, both sexes (%)|97.6|97.9
Australia|Literacy rate, population 25-64 years, both sexes (%)|99.1|99.2
Afghanistan|Government expenditure on education as a percentage of GDP (%)|3.2|3.4
Albania|Government expenditure on education as a percentage of GDP (%)|3.9|4.0
Australia|Government expenditure on education as a percentage of GDP (%)|5.3|5.2
Afghanistan|Completion rate, upper secondary education, both sexes (%)|.|.
Albania|Completion rate, upper secondary education, both sexes (%)|68.4|70.1
Australia|Completion rate, upper secondary education, both sexes (%)|91.2|92.0
;
run;

/* mirrors the source's indicator allow-list filter (lines 24-37), trimmed
   to the three indicators represented in the sample above */
data goodstats;
	set goodstats;
	if "indicator name"n not in
	("Government expenditure on education as a percentage of GDP (%)",
	"Literacy rate, population 25-64 years, both sexes (%)",
	"Completion rate, upper secondary education, both sexes (%)") then delete;
run;

PROC freq data=goodstats;
	tables "indicator name"n;
	run;
PROC freq data=goodstats;
	tables "Country name"n;
	run;
proc means data = goodstats
    NMISS missing;
run;

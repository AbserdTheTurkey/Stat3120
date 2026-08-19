/* Derived from "Final Projects (2).sas" (AbserdTheTurkey/Stat3120), lines
   209-217 -- the closing summary step. The original profiles
   CompletionRateUpperSec with PROC UNIVARIATE and writes mean/median/std/
   skewness/kurtosis to an OUTPUT OUT= summary dataset. The PROC step below
   is the same, with one fix: the source is missing the semicolon that ends
   "proc univariate data=project.finstats" (it runs straight into the VAR
   statement on the next line with no terminator), which is invalid SAS --
   here it's written as two properly terminated statements. Input is a
   small inline sample of CompletionRateUpperSec values matching the
   original column. */

data finstats;
	input CompletionRateUpperSec;
	datalines;
41.0
68.4
91.2
38.5
88.0
72.3
90.1
92.4
22.1
93.6
85.7
55.9
96.0
48.2
63.0
;
run;

proc univariate data=finstats;
    var CompletionRateUpperSec;
    output out=StatsSummary
        mean=Mean
        median=Median
        std=StdDev
        skewness=Skewness
        kurtosis=Kurtosis;
run;

proc print data=StatsSummary; run;

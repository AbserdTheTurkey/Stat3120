/* Derived from "Final Projects (2).sas" (AbserdTheTurkey/Stat3120), lines
   112-125. The original regresses HumanCapitalIndex on GovEdExpendPerGDP and
   GovEdExpendPerTotal (with STB/CLB/VIF diagnostics), outputs predicted
   values and studentized residuals, then re-profiles those residuals with
   PROC UNIVARIATE and PROC MEANS. All three PROC steps are unmodified from
   the source; only the input rows are a small inline sample matching the
   original three-column layout. */

data finstats;
	input "Country name"n $ HumanCapitalIndex GovEdExpendPerGDP GovEdExpendPerTotal;
	datalines;
Afghanistan 0.40 3.2 12.1
Albania 0.63 3.9 14.0
Australia 0.79 5.3 13.8
Bangladesh 0.46 2.0 11.9
Belgium 0.75 6.4 11.1
Brazil 0.56 5.9 15.0
Canada 0.80 5.3 12.5
Denmark 0.77 7.6 13.4
Ethiopia 0.38 4.7 24.5
Finland 0.77 6.8 11.9
Germany 0.75 4.9 9.7
India 0.49 3.8 14.1
Japan 0.78 3.4 8.9
Kenya 0.52 5.3 17.6
Mexico 0.61 4.3 17.5
Nigeria 0.36 1.7 5.5
Norway 0.77 7.9 15.9
Peru 0.60 3.9 16.6
Poland 0.73 4.6 10.2
Vietnam 0.69 4.2 15.5
;
run;

PROC REG data= finstats;
model HumanCapitalIndex =
	GovEdExpendPerGDP
	GovEdExpendPerTotal
  	/stb clb vif
  	;
output out=stdres p= predict student=resids;
RUN;
proc univariate data = stdres cibasic (alpha=.05) normal plot;
var resids;
run;
proc means data = stdres;
var resids;
run;

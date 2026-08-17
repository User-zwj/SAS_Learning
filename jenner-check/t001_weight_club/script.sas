/* Adapted from Book_Chp1.sas (User-zwj/SAS_Learning) — unmodified logic,
 * this is the repo's own weight_club exercise: two ways to read the same
 * DATALINES (column input, then comma-delimited input), a running PROC
 * PRINT, and a PROC TABULATE summary by team. */

data weight_club;
	input IdNumber Name $ 6-20 Team $ 22-27 StartWeight EndWeight;
	Loss = StartWeight - EndWeight;
	datalines;
	1023 David Shaw 	red 189 165
	1049 Amelia Serrano yellow 145 124
	1219 Alan Nance 	red 210 192
	1246 Ravi Sinha 	yellow 194 177
	1078 Ashley McKnight red 127 118
	;
run;

/* Infile datalines delimiter=","; */
data weight_club;
	Infile datalines delimiter=",";
	length Name $14 IdNumber 4;  /*This is needed*/
	input IdNumber Name $ Team $ StartWeight EndWeight;
	Loss = StartWeight - EndWeight;
	datalines;
	1023, David Shaw, red, 189, 165
	1049, Amelia Serrano, yellow, 145, 124
	1219, Alan Nance, red, 210, 192
	1246, Ravi Sinha, yellow, 194, 177
	1078, Ashley McKnight, red, 127, 118
	;
run;

proc print data=weight_club;
	title "Health Club Data";
run;

/* Showing mean starting weight, ending weight, loss weight for each team */
proc tabulate data=weight_club;
	class team;
	var StartWeight EndWeight Loss;
	table team, mean*(StartWeight EndWeight Loss);  /*horizontal split by team; col names are Start...*/
	title "Mean Starting Weight, Ending Weight,";
	title2 "and Weight Loss";
run;

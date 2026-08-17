/* Adapted from Book_Chp7.sas (User-zwj/SAS_Learning) — same logic; the
 * original INFILE pointed at a hardcoded local path
 * (/home/u58907790/sasuser.v94/excel_files/populartours), so this bundle
 * inlines the repo's own `populartours` data file as DATALINES instead.
 * The WORK library replaces the mylib LIBNAME. */

data populartours;
	input Country $ Nights AirCost LandCost Vendor $;
	datalines;
Japan 8 982 1020 Express
Greece 12 . 748 Express
NewZealand 16 1368 1539 Southsea
Ireland 7 787 628 Express
Venezuela 9 426 505 Mundial
Italy 8 852 598 Express
Russia 14 1106 1024 A-B-C
Switzerland 9 816 834 Tour2000
Australia 12 1299 1169 Southsea
Brazil 8 682 610 Almeida
;
run;

proc print data=populartours;
	title 'Data Set populartours';
run;

/* Page110 - Using Arithmetic Operators in Assignment Statements */
data newtour;
	set populartours;
	TotalCost = AirCost + LandCost;
	PeakAir = AirCost*1.10+8;
	NightCost = LandCost/Nights;
run;

proc print data=newtour;
	var Country Nights AirCost LandCost TotalCost PeakAir NightCost;
	title 'Costs for Tours';
run;

/* Page113 - Combining Functions */
/* Sum will ignore missing values; Sum is different from + */
data moretour;
	set populartours;
	RoundAir = round(AirCost,50);
	TotalCostR = round(AirCost+LandCost,100);
	CostSum = sum(AirCost,LandCost);
	RoundSum = round(sum(AirCost,LandCost),100);
run;

proc print data=moretour;
	var Country AirCost LandCost RoundAir TotalCostR CostSum RoundSum;
	title 'Rounding and Summing Values';
run;

/* Page114 - Comparing Numeric Variables */
data toursunder2K;
	set populartours;
	TotalCost = AirCost + LandCost;
	if TotalCost gt 2000 then delete;
run;

proc print data=toursunder2K;
	var Country Nights AirCost LandCost TotalCost Vendor;
	title 'Tours $2000 or less';
run;

data toursunder2K2;
	set populartours;
	TotalCost = AirCost + LandCost;
	if TotalCost gt 2000 or TotalCost =. then delete;
run;

proc print data=toursunder2K2;
	var Country Nights AirCost LandCost TotalCost Vendor;
	title 'Tours $2000 or less';
run;

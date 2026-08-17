/* Adapted from Book_Chp12.sas (User-zwj/SAS_Learning) — same column INPUT
 * and BY-group logic; the original INFILE pointed at a hardcoded local
 * path (/home/u58907790/sasuser.v94/excel_files/tourrevenue), so this
 * bundle inlines the repo's own `tourrevenue` rows as DATALINES. The WORK
 * library replaces the mylib LIBNAME. */

data tourrevenue;
	infile datalines truncover;
	input Country $1-11 LandCost Vendor $ NumberOfBookings;
	datalines;
France      575  Express  10
Spain       510  World    12
Brazil      540  World    6
India       489  Express  .
Japan       720  Express  10
Greece      698  Express  20
New Zealand 1489 Southsea 6
Venezuela   425  World    8
Italy       468  Express  9
USSR        924  World    6
Switzerland 734  World    20
Australia   1079 Southsea 10
Ireland     558  Express  9
;
run;

proc print data=tourrevenue;
	title 'Data Set tourrevenue';
run;

/* Page189 - Creating a Running Total */
data total;
	set tourrevenue;
	TotalBookings+NumberOfBookings;
run;

proc print data=total;
	var Country NumberOfBookings TotalBookings;
	title 'Total Tours Booked';
run;

/* Page191 - Obtaining a Total for Each By Group */
proc sort data=tourrevenue out=sorttour;
	by Vendor;
run;

proc print data=sorttour;
	title 'Sorted Tourrevenue';
run;

data totalby;
	set sorttour;
	by Vendor;
	if First.Vendor then VendorBookings=0;
	VendorBookings+NumberOfBookings;
run;

proc print data=totalby;
	title 'Summary of Bookings by Vendor';
run;

/* Page192 */
data totalby2(drop=country landcost);
	set sorttour;
	by Vendor;
	if First.vendor then VendorBookings=0;
	VendorBookings+NumberOfBookings;
	if Last.Vendor;
run;

proc print data=totalby2;
	title 'Total Bookings by Vendor';
run;

/* Page197 - Largest value of Revenue */
data mostrevenue;
	set tourrevenue;
	retain HoldRevenue;
	Revenue = LandCost*NumberOfBookings;
	if Revenue>HoldRevenue then HoldRevenue=Revenue;
run;

proc print data=mostrevenue;
	var Country LandCost NumberOfBookings Revenue HoldRevenue;
	title 'Tour Revenue';
run;

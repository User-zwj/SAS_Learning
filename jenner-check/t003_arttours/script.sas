/* Adapted from Book_Chp9.sas (User-zwj/SAS_Learning) — same column INPUT
 * and conditional logic; the original INFILE pointed at a hardcoded local
 * path (/home/u58907790/sasuser.v94/excel_files/arttours), so this bundle
 * inlines the repo's own `arttours` rows as DATALINES. The WORK library
 * replaces the mylib LIBNAME. A representative slice of the chapter's
 * IF-THEN/ELSE exercises is kept below. */

data arttours;
	infile datalines truncover;
	input City $1-9 Nights 11 LandCost 13-16 NumberOfEvents 18
		EventDescription $20-36 TourGuide $38-45
		BackUpGuide $47-54;
	datalines;
Rome      3 750  7 4 M, 3 G          D'Amico  Torres
Paris     8 1680 6 5 M, 1 other      Lucas    Lucas
London    6 1230 5 3 M, 2 G          Wilson   Lucas
New York  6 .    8 5 M, 1 G, 2 other Lucas    D'Amico
Madrid    3 370  5 3 M, 2 other      Torres   D'Amico
Amsterdam 4 580  6 3 M, 3 G                   Vandever
;
run;

proc print data=arttours;
	title 'Data Set arttours';
run;

/* Page142 - Selecting Observations Based on a Simple Condition */
data revise;
	set arttours;
	if City='Rome' then LandCost = LandCost+30;
	if NumberOfEvents>Nights then Calendar='Check schedule';
	if TourGuide='Lucas' and Nights>7 then TourGuide='Torres';
run;

proc print data=revise;
	var City Nights LandCost NumberOfEvents TourGuide Calendar;
	title 'Tour Information';
run;

/* Page144 - Creating a Series of Mutually Exclusive Conditions */
data prices;
	set arttours;
	if LandCost>=1500 then Price='High  ';
		else if LandCost>=700 then Price='Midum';
			else Price='Low';
run;

proc print data=prices;
	var City LandCost Price;
	title 'Tour Prices';
run;

/* Page152 - Comparing Uppercase and Lowercase Characters */
data newguide;
	set arttours;
	if upcase(City)='MADRID' then TourGuide='Balarezo';
run;

proc print data=newguide;
	var City TourGuide;
	title 'Tour Guides';
run;

/* Page155 - Finding a Value Anywhere within Another Character Value */
data otherevent;
	set arttours;
	if index(EventDescription, 'other') then OtherEvents='Yes';
		else OtherEvents='No';
run;

proc print data=otherevent;
	var City EventDescription OtherEvents;
	title 'Tour Events';
run;

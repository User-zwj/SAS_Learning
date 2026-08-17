/* Adapted from Book_Chp13.sas (User-zwj/SAS_Learning) — same column INPUT,
 * ARRAY, and DO-loop logic; the original INFILE pointed at a hardcoded
 * local path (/home/u58907790/sasuser.v94/excel_files/attractions), so
 * this bundle inlines the repo's own `attractions` rows as DATALINES.
 * The WORK library replaces the mylib LIBNAME. */

data attractions;
	infile datalines truncover;
	input City $1-9 Museums 11 Galleries 13 Other 15 TourGuide $17-24 YearsExperience 26;
	datalines;
Rome      4 3 . D'Amico  2
Paris     5 . 1 Lucas    5
London    3 2 . Wilson   3
New York  5 1 2 Lucas    5
Madrid    . . 5 Torres   4
Amsterdam 3 3 .          .
;
run;

proc print data=attractions;
	title 'Data set attractions';
run;

/* Page202 - Performing More Than One Action in an IF-THEN statement */
data updatedattractions;
	set attractions;
	if City='Madrid' then Museums=3;
	if City='Madrid' then Other=2;
	if City='Amsterdam' then TourGuide='Vandever';
	if City='Amsterdam' then YearsExperience=4;
run;

proc print data=updatedattractions;
	title 'Updated Data set attractions';
run;

/* Page206 - Selecting the Current Variable */
data changes;
	set attractions;
	array changelist{3} Museums Galleries Other;
	do Count=1 to 3;
		if changelist{Count}=. then changelist{Count}=0;
	end;
run;

proc print data=changes;
	title 'Tour Attractions';
run;

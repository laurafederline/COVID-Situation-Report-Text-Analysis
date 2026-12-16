/* cap input rows for the captured run */
options obs=100;
/* sitreps library and a small stand-in for the imported section headers */
libname sitreps '.';
data txt_headers;
	length header $60 text $200;
	input sitrep header $char60.;
	text='sample text';
	datalines;
1 HIGHLIGHTS
2 SUMMARY
3 RECOMMENDATIONS AND ADVICE
4 RECOMMENDATIONS AND ADVICE FOR THE PUBLIC
5 SITUATION IN FOCUS
6 SUBJECT IN FOCUS
7 TECHNICAL FOCUS
8 CASES
9 RISK ASSESSMENT
;
run;
data sitreps.txt_headers;
	set txt_headers;
run;

/* cap input rows for the captured run */
options obs=100;
/* sitreps library and a small stand-in for the one-word-per-row dataset */
libname sitreps '.';
data sitreps.txt_1word;
	length header_alias $41 text_1word $20;
	input sitrep header_alias $char20. text_1word $;
	datalines;
1 Highlights           The
1 Highlights           cases
1 Highlights           cases
1 Highlights           Coronavirus
1 Highlights           2019-nCoV
1 Highlights           email@who.int
1 Highlights           quarantine
1 Highlights           and
1 Highlights           Quarantine
1 Highlights           cases
1 Highlights           surveillance
1 Highlights           (WHO)
;
run;

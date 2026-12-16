/* cap input rows for the captured run */
options obs=100;
/* sitreps library and a small stand-in for the header-aliased report text */
libname sitreps '.';
data sitreps.txt_headers_alias;
	length header $40 header_alias $41 text $2000;
	do sitrep=1 to 2;
		header='SUMMARY'; header_alias='Highlights';
		text='';
		do k=1 to 12;
			text=catx(' ',text,'Cases were reported in new areas.','Health authorities continue to monitor contacts.','Travellers should wash hands often/regularly.');
		end;
		output;
	end;
	drop k;
run;

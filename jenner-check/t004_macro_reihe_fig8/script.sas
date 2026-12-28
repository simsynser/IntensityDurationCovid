/* sample of the model output the script reads as work.fig8 */
data fig8;
	do t=1 to 100;
		Scenario2_Austria=24*exp(-((t-40)**2)/(2*14**2));
		Scenario5_Austria=30*exp(-((t-35)**2)/(2*12**2));
		Scenario2_Sweden=18*exp(-((t-50)**2)/(2*16**2));
		Scenario5_Sweden=26*exp(-((t-45)**2)/(2*13**2));
		output;
	end;
	drop t;
run;

libname outty "%sysfunc(pathname(work))";
/*Figure 8*/

%MACRO reihe();
	proc sql ;
		create table seppal as
		select name,
				monotonic() as number 
		from dictionary.columns
		where memname = 'FIG8' and LIBNAME='WORK';
	quit;
	proc sql;
		select count(name) into: counter from dictionary.columns where memname = 'FIG8' and LIBNAME='WORK';
	quit;
	%do i=1 %to &counter.;
		proc sql;
			select distinct name into: names from seppal (where=(number=&i.));
		quit;

		%if &i.<=2 %then %do;
			%let Boarder=21.7956;
		%end;

		%else %do;
			%let Boarder=5.8;
		%end;

		data javier_&i. (keep=ICU Scenario reffy time);
			set work.fig8;
			format Scenario $30. ;
			rename &names.=ICU;
			Scenario="&&names.";
			reffy=&Boarder;
			time=_N_;
		run;

		


	%end;

	data jaime;
		set javier:;
	run;

	proc datasets lib=work;
		delete javier_:;
	run;
	quit;

%MEND;
%reihe;

data outty.fig8;
	set work.jaime;
run;

title1 "Product Sales";

PROC FORMAT ;
VALUE $CARLOS 	"Scenario2_Austria" = "Scenario 7 Austria, R0=2.3"
				"Scenario5_Austria" = "Scenario 9 Austria, R0=3.15"
				"Scenario2_Sweden" = "Scenario 8 Sweden, R0=2.3"
				"Scenario5_Sweden" = "Scenario 10 Sweden, R0=3.15" ;
RUN ;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig8';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";
proc sgpanel data=outty.fig8;
	panelby Scenario /LAYOUT= PANEL NOVARNAME;
	format Scenario $CARLOS.;
	colaxis grid label="time [days]";
	rowaxis  grid label="number of ICU per 100000 inhabitants";
	series x=time y=ICU			/ markers lineattrs=(pattern=solid color=blue thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=blue) name="A" legendlabel='number of ICU needed per 100000 inhabitants';
	refline reffy /axis=y  lineattrs=(pattern=shortdash color=black thickness=2) name="F" legendlabel='number of ICU available per 100000 inhabitants';
	*xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time[days]" labelattrs=(size=8 weight=normal) values=(0 to 2500 by 100);
	*yaxis valueattrs=(size=8) values=(0 to 25 by 1) minor label = "Number of ICU per 100000 inhabitants" labelattrs=(size=8 weight=normal); 		
	*keylegend "A" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig8';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";
proc sgpanel data=outty.fig8;
	panelby Scenario /LAYOUT= PANEL NOVARNAME;
	format Scenario $CARLOS.;
	colaxis grid label="time [days]";
	rowaxis  grid label="number of ICU per 100000 inhabitants";
	series x=time y=ICU			/ markers lineattrs=(pattern=solid color=blue thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=blue) name="A" legendlabel='number of ICU needed per 100000 inhabitants';
	refline reffy /axis=y  lineattrs=(pattern=shortdash color=black thickness=2) name="F" legendlabel='number of ICU available per 100000 inhabitants';
	*xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time[days]" labelattrs=(size=8 weight=normal) values=(0 to 2500 by 100);
	*yaxis valueattrs=(size=8) values=(0 to 25 by 1) minor label = "Number of ICU per 100000 inhabitants" labelattrs=(size=8 weight=normal); 		
	*keylegend "A" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

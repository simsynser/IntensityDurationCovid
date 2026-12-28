/* sample of the model output the script reads as work.fig6 */
data fig6;
	do Time=1 to 100;
		Sc1_02=0.85*(1-exp(-Time/18));
		Sc1_03=0.75*(1-exp(-Time/20));
		Sc1_04=0.6499999999999999*(1-exp(-Time/22));
		Sc2_02=0.8*(1-exp(-Time/21));
		Sc2_03=0.7000000000000001*(1-exp(-Time/23));
		Sc2_04=0.6*(1-exp(-Time/25));
		Sc3_02=0.75*(1-exp(-Time/24));
		Sc3_03=0.65*(1-exp(-Time/26));
		Sc3_04=0.5499999999999999*(1-exp(-Time/28));
		Sc4_02=0.7*(1-exp(-Time/27));
		Sc4_03=0.6000000000000001*(1-exp(-Time/29));
		Sc4_04=0.49999999999999994*(1-exp(-Time/31));
		Sc5_02=0.65*(1-exp(-Time/30));
		Sc5_03=0.55*(1-exp(-Time/32));
		Sc5_04=0.44999999999999996*(1-exp(-Time/34));
		Sc6_02=0.6*(1-exp(-Time/33));
		Sc6_03=0.5*(1-exp(-Time/35));
		Sc6_04=0.3999999999999999*(1-exp(-Time/37));
		output;
	end;
run;

libname outty "%sysfunc(pathname(work))";
/*Figure 6*/


%MACRO reihe();
	proc sql ;
		create table seppal as
		select name,
				input(substr(name,3,1),best12.) as number 
		from dictionary.columns
		where memname = 'FIG6' and LIBNAME='WORK' and name ne "Time";
	quit;
	proc sql;
		select distinct (max(number)) into: counter from seppal;
	quit;
	%do i=1 %to &counter.;
		proc sql;
			select distinct name into: names separated by " " from seppal (where=(number=&i.));
			select distinct name into: names2 separated by "|" from seppal (where=(number=&i.));
		quit;


		data javier_&i.;
			set work.fig6 (keep=&names. time);
			format Scenario $30. ;
			%do j=1 %to 3;
				%let ansi=%scan(&names2.,&j.,%str(|));
				%if &j=1 %then %do;
					rename &ansi.= SC_02;
				%end;
				%else %if &j=2 %then %do;
					rename &ansi.= SC_03;
				%end;
				%else %if &j=3 %then %do;
					rename &ansi.= SC_04;
				%end;	
			%end;
			Scenario="Scenario"||" "||strip("&i");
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

data outty.fig6;
	set work.jaime;
run;

PROC FORMAT ;
VALUE $FERENCZ 	"Scenario 1" = "Scenario 1, R0=3.51"
				"Scenario 2" = "Scenario 2, R0=2.3"
				"Scenario 3" = "Scenario 3, R0=1.53"
				"Scenario 4" = "Scenario 4, R0=4.8"
				"Scenario 5" = "Scenario 5, R0=3.15"
				"Scenario 6" = "Scenario 6, R0=2.1" ;
RUN ;


ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig6';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgpanel data=outty.fig6;
	panelby Scenario /LAYOUT= PANEL NOVARNAME COLUMNS=2;
	format Scenario $FERENCZ.;
	colaxis grid label="duration of measure application [days]";
	rowaxis  grid label="relative fatalities";
	series x=time y=SC_02			/ markers lineattrs=(pattern=solid color=black thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=black) name="A" legendlabel='20% Contact Reduction';
	series x=time y=SC_03			/ markers lineattrs=(pattern=longdash color=blue thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=blue) name="B" legendlabel='30% Contact Reduction';
	series x=time y=SC_04			/ markers lineattrs=(pattern=shortdash color=green thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=green) name="C" legendlabel='40% Contact Reduction';
	*keylegend "A" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig6';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgpanel data=outty.fig6;
	panelby Scenario /LAYOUT= PANEL NOVARNAME COLUMNS=2;
	format Scenario $FERENCZ.;
	colaxis grid label="duration of measure application [days]";
	rowaxis  grid label="relative fatalities";
	series x=time y=SC_02			/ markers lineattrs=(pattern=solid color=black thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=black) name="A" legendlabel='20% Contact Reduction';
	series x=time y=SC_03			/ markers lineattrs=(pattern=longdash color=blue thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=blue) name="B" legendlabel='30% Contact Reduction';
	series x=time y=SC_04			/ markers lineattrs=(pattern=shortdash color=green thickness=1) markerattrs=(size=2.9 symbol=circlefilled color=green) name="C" legendlabel='40% Contact Reduction';
	*keylegend "A" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

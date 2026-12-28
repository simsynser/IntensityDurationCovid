/* sample of the model output the script reads as work.fig7 */
data fig7;
	do t=1 to 100;
		CR0=900*(1-exp(-t/20));
		CR01=800*(1-exp(-t/22));
		CR02=690*(1-exp(-t/24));
		CR03=560*(1-exp(-t/26));
		CR04=420*(1-exp(-t/28));
		output;
	end;
	drop t;
run;

libname outty "%sysfunc(pathname(work))";
/*Figure 7*/
proc sql;
	select distinct max(CR0) into :max from work.fig7;
quit;

data outty.fig7;
	set work.fig7;
	CR0=CR0/&max.;
	CR01=CR01/&max.;
	CR02=CR02/&max.;
	CR03=CR03/&max.;
	CR04=CR04/&max.;
	time=_N_;
run;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig7';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgplot data=outty.fig7 ; 
	series x=time y=CR0			/ markers lineattrs=(pattern=solid color=black thickness=1) markerattrs=(size=7 symbol=circlefilled color=black) name="A" legendlabel='0% Contact Reduction';
	series x=time y=CR01		/ markers lineattrs=(pattern=shortdash color=blue thickness=1) markerattrs=(size=7 symbol=circlefilled color=blue) name="B" legendlabel='10% Contact Reduction';
	series x=time y=CR02		/ markers lineattrs=(pattern=longdash color=green thickness=1) markerattrs=(size=7 symbol=circlefilled color=green) name="C" legendlabel='20% Contact Reduction';
	series x=time y=CR03		/ markers lineattrs=(pattern=solid color=red thickness=1) markerattrs=(size=7 symbol=circlefilled color=red) name="D" legendlabel='30% Contact Reduction';
	series x=time y=CR04		/ markers lineattrs=(pattern=solid color=purple thickness=1) markerattrs=(size=7 symbol=circlefilled color=purple) name="E" legendlabel='40% Contact Reduction';
	refline 200 /axis=x  lineattrs=(pattern=shortdash color=black thickness=2) name="F" legendlabel='Measures Removed';
	xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time [days]" labelattrs=(size=8 weight=normal) values=(0 to 400 by 10);
	yaxis valueattrs=(size=8) values=(0 to 1 by 0.05) minor label = "relative fatalities" labelattrs=(size=8 weight=normal); 		
	keylegend "A" "B" "C" "D" "E" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

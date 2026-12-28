/* sample of the model output the script reads as work.fig9 */
data fig9;
	do t=1 to 100;
		ICU=24*exp(-((t-45)**2)/(2*15**2));
		output;
	end;
	drop t;
run;

libname outty "%sysfunc(pathname(work))";
/*Figure 9*/
data outty.fig9;
	set work.fig9;
	time=_N_;
run;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig9';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgplot data=outty.fig9 ; 
	series x=time y=ICU			/ markers lineattrs=(pattern=solid color=blue thickness=1) markerattrs=(size=7 symbol=circlefilled color=blue) name="A" legendlabel='Number of ICU needed per 100000 inhabitants';
	refline 21.7956 /axis=y  lineattrs=(pattern=shortdash color=black thickness=2) name="F" legendlabel='number of ICU available per 100000 inhabitants';
	xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time[days]" labelattrs=(size=8 weight=normal) values=(0 to 2500 by 100);
	yaxis valueattrs=(size=8) values=(0 to 25 by 1) minor label = "number of ICU per 100000 inhabitants" labelattrs=(size=8 weight=normal); 		
	keylegend "A" "F"/ location=outside position=bottom valueattrs=(size=5) across=4;

run;

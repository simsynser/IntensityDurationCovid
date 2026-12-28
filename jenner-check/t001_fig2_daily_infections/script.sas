/* sample of the model output the script reads as work.fig2 */
data fig2;
	do t=1 to 100;
		_3=600000*pdf('normal',t,40,9)/pdf('normal',40,40,9);
		_2_7=500000*pdf('normal',t,48,10)/pdf('normal',48,48,10);
		_2_4=400000*pdf('normal',t,58,12)/pdf('normal',58,58,12);
		_2_1=300000*pdf('normal',t,72,14)/pdf('normal',72,72,14);
		output;
	end;
	drop t;
run;

libname outty "%sysfunc(pathname(work))";
/*Figure 2*/
data outty.fig2;
	set work.fig2;
	time=_N_;
run;




ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig2';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgplot data=outty.fig2 (where=(time<=200)); 
	series x=time y=_3			/ markers lineattrs=(pattern=solid color=black thickness=1) markerattrs=(size=7 symbol=circlefilled color=black) name="A" legendlabel='R0=3';
	series x=time y=_2_7		/ markers lineattrs=(pattern=shortdash color=blue thickness=1) markerattrs=(size=7 symbol=circlefilled color=blue) name="B" legendlabel='R0=2.7';
	series x=time y=_2_4		/ markers lineattrs=(pattern=longdash color=green thickness=1) markerattrs=(size=7 symbol=circlefilled color=green) name="C" legendlabel='R0=2.4';
	series x=time y=_2_1		/ markers lineattrs=(pattern=solid color=red thickness=1) markerattrs=(size=7 symbol=circlefilled color=red) name="D" legendlabel='R0=2.1';
	xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time[days]" labelattrs=(size=8 weight=normal) values=(0 to 200 by 10);
	yaxis valueattrs=(size=8) values=(0 to 600000 by 10000) minor label = "Daily Infections per 100K inhabitants" labelattrs=(size=8 weight=normal); 		
	keylegend "A" "B" "C" "D"/ location=outside position=bottom valueattrs=(size=7) across=4;

run;

data outty.fig2a;
	set outty.fig2;
	_3a=_3/9065000*100;
	_27a=_2_7*100/9065000;
	_24a=_2_4*100/9065000;
	_21a=_2_1*100/9065000;
run;

ods _all_ close;

ods graphics / reset outputfmt=png noborder imagename='fig2a';

ods listing
       image_dpi=300
       gpath="%sysfunc(pathname(work))";

proc sgplot data=outty.fig2a (where=(time<=200)); 
	series x=time y=_3a			/ markers lineattrs=(pattern=solid color=black thickness=1) markerattrs=(size=7 symbol=circlefilled color=black) name="A" legendlabel='R0=3';
	series x=time y=_27a		/ markers lineattrs=(pattern=shortdash color=blue thickness=1) markerattrs=(size=7 symbol=circlefilled color=blue) name="B" legendlabel='R0=2.7';
	series x=time y=_24a		/ markers lineattrs=(pattern=longdash color=green thickness=1) markerattrs=(size=7 symbol=circlefilled color=green) name="C" legendlabel='R0=2.4';
	series x=time y=_21a		/ markers lineattrs=(pattern=solid color=red thickness=1) markerattrs=(size=7 symbol=circlefilled color=red) name="D" legendlabel='R0=2.1';
	xaxis valueattrs=(size=8 color=black) display=(noticks) offsetmin=0.02 offsetmax=0.02 label = "time[days]" labelattrs=(size=8 weight=normal) values=(0 to 200 by 10);
	yaxis valueattrs=(size=8) values=(0 to 8 by 0.5) minor label = "daily Infections [% total population]" labelattrs=(size=8 weight=normal); 		
	keylegend "A" "B" "C" "D"/ location=outside position=bottom valueattrs=(size=7) across=4;

run;

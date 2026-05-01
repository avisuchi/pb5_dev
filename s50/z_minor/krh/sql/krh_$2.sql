//	//		A/c Head wise Fortnightly Expenses	//	//

select	max(ac.ac_cd) as ac_cd,	
			max(ac.ac_title) as ac_title,	
			max(dateformat(ph.docdt, 'yyyy mm'))||'               '||max(dateformat(ph.docdt, 'Mmm yy')) as mnth,	
			max(if day(ph.docdt) <= 15 then 1 else 2 endif) as fn,	
			sum(pd.amt) as amt	

from		min.df_ac				ac,	
			min.tr_petty			ph,	
			min.tr_petty_detl		pd	

where		(ph.petty_ix = pd.petty_ix)	
and		(pd.ac_ix = ac.ac_ix)	
and		(ac.ac_type = 'L')	
and		(ph.docdt >= date('2002/09/01'))		
and		(ph.docdt <= date('2002/11/30'))		

group by ac.ac_ix, dateformat(ph.docdt, 'yyyy mm'), (if day(ph.docdt) <= 15 then 1 else 2 endif)				

order by 1, 2, 3, 4	 	

;


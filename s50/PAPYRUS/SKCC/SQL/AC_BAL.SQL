select	(ac.ac_cd) as ac_cd,
			max(ac.ac_title) as ac_title,
			sum(fd.amt) as bal_amt						

from		min.df_ac			ac,
			min.tr_fa_detl		fd		

where		(ac.ac_ix = fd.ac_ix)	
and		(ac.ac_cd = 'A015')
group by ac.ac_cd	

;
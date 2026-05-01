select	(co.co_cd) as co_cd,
			(ay.long_yr) as acyear_title,
			(lc.location_title) as location_title,
			(dn.ref_no)	as ref_no,
			(dn.ref_dt)	as ref_dt,
			(dn.day_nos) as day_nos,	
			(dn.daynos_ix) as daynos_ix		

from		min.df_co					co,
			min.df_acyear				ay,
			min.df_location			lc,	
			min.tr_extra_daynos		dn	

where		(dn.co_ix = co.co_ix)		
and		(dn.acyear_ix = ay.acyear_ix)
and		(dn.location_ix = lc.location_ix)

;	


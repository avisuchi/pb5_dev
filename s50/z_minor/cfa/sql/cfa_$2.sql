select	(ih.inv_ix) as inv_ix,	
			(ih.inv_no) as inv_no,	
			(ih.inv_dt) as inv_dt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(ih.narr) as narr,	
			(ih.net_amt) as net_amt,	
			(ih.cf_amt) as cf_amt,	
			(ih.comm_amt) as comm_amt,	
			(jb.job_ix) as job_ix,	
			(jb.job_no) as job_no,	
			(jb.job_dt) as job_dt,	
			(jb.goods_desc) as goods_desc		
				
from		min.df_ac			ac,
			min.tr_job			jb,
			min.tr_inv			ih		
					
where		(ih.job_ix = jb.job_ix)
and		(ih.ac_ix = ac.ac_ix)
and		(ih.co_ix = :arg_co_ix)		
and		(ih.ac_ix = :arg_ac_ix)		
and		(ih.inv_dt >= :arg_fr_date)	
and		(ih.inv_dt <= :arg_to_date)	
			
;	


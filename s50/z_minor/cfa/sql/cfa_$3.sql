select	(jb.job_ix) as job_ix,	
			(jb.job_no) as job_no,	
			(jb.job_dt) as job_dt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(ih.inv_no) as inv_no,	
			(ih.inv_dt) as inv_dt,	
			(ih.net_amt) as amt			
				
from		min.df_ac			ac,	
			min.tr_job			jb,	
			min.tr_inv			ih	
					
where		(jb.job_ix = ih.job_ix)
and		(ih.ac_ix = ac.ac_ix)	

union all	

select	(jb.job_ix) as job_ix,	
			(jb.job_no) as job_no,	
			(jb.job_dt) as job_dt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(ih.inv_no) as inv_no,	
			(ih.inv_dt) as inv_dt,	
			(ih.net_amt) as amt			
				
from		min.df_ac			ac,	
			min.tr_job			jb,	
			min.tr_inv			ih,	
			min.tr_fa			fh,	
			min.tr_fa_detl		fd		
					
where		(jb.job_ix = ih.job_ix)
and		(ih.ac_ix = ac.ac_ix)	
and		(ih.job_ix = fd.job_ix)	
and		(ih.ac_ix = fd.ac_ix)	
and		(fh.fa_ix = fd.fa_ix)	
and		(fh.min_mid = 'd_tr_fa_1')

//order by	job_no, inv_no, inv_dt	

;
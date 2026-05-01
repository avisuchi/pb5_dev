select	(co.co_cd) as co_cd,   
         (pb.pb_cd) as pb_cd,   
         (ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,   
         (fh.fa_date) as fa_date,   
         (fh.ref_no) as ref_no,	   
         (fd.amt) as amt,	   
         (fd.drcr) as drcr, 
         (jb.job_no) as job_no, 
         (fd.fa_ix) as fa_ix		   
         
from		min.df_co			co,
			min.df_ac			ac,   
         min.df_pb			pb,   
         min.tr_fa			fh,   
         min.df_acyear		ay,		
         min.tr_fa_detl		fd		
			left outer join	min.tr_job	jb	on	fd.job_ix = jb.job_ix   
    
where		(fh.fa_ix = fd.fa_ix)	
and		(fh.co_ix = co.co_ix)	
and		(fh.pb_ix = pb.pb_ix)	
and		(fd.ac_ix = ac.ac_ix)	
and		(fh.min_mid = 'd_tr_fa_1')		
and		(ay.from_dt <= fh.fa_date)		
and		(ay.to_dt >= fh.fa_date)		
and		(ay.acyr_closed_yn = 'N')      


;
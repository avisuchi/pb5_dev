select	(fd.cq_no) as cq_no,	
			(fd.ref_no) as docno,	
			(fd.fa_date) as docdt,	
			(ac.ac_cd) as ac_cd,						
			(ac.ac_title) as ac_title,						
			(fd.amt) as amt,	
			isnull(ag.agrmnt_no,'') as agr_no,
			trim(ie.inex_cd) as inex,	
			isnull(fd.instl_detl,'') as instl_no,	
			isnull(fx.fd_docno,'') as fdr_no		

from		min.df_ac		ac,	
			min.tr_fa_detl	fd
			left outer join						
			min.tr_agrmnt	ag	on	fd.agrmnt_ix = ag.agrmnt_ix		
			left outer join	
			min.df_inex		ie	on	fd.inex_ix = ie.inex_ix		
			left outer join						
			min.df_fd		fx	on	fd.fd_ix = fx.fd_ix		

where		(fd.ac_ix = ac.ac_ix)	
and		(isnull(fd.cq_no, '') <> '')	
and		(fd.fa_date >= date('2002/01/01'))		

;


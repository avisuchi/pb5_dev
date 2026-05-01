select	1 as ty,
			'ALL' as descp,
			max( ac.print_pos ) as slno,   
			max( ac.ac_cd ) as acgr_cd,
			max( ac.ac_title ) as acgr_title,	
			sum( fd.amt ) as amt,
			'' as gr            

from		min.df_co			co,	
			min.df_ac			ac,   
			min.tr_fa			fh,   
			min.tr_fa_detl		fd,
			min.d$_ac_range	ar				
			
where		(fd.fa_ix = fh.fa_ix)	
and		(fd.ac_ix = ac.ac_ix)		
and		(fh.co_ix = co.co_ix)	
and		(fh.co_ix = :arg_co_ix or :arg_co_ix is null)		
and		(fd.ac_ix = ar.ac_ix)	
and		(fh.fa_date >= date(:arg_fr_date) or :arg_fr_date is null)	
and		(fh.fa_date <= date(:arg_to_date) or :arg_to_date is null)		

group by	ac.ac_ix
 
having	amt <> 0 	

;


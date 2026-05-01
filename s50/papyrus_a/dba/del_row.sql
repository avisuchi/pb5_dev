

delete	
from		min.tr_fa_detl_z		
from		min.tr_fa_z			fh,			
			min.tr_fa_detl_z	fd		
where		(fh.fa_ix = fd.fa_ix)
and		(fh.min_mid = 'd_tr_rcpt_st_1')	
and		not exists	(	select	null	
								from		min.tr_rcpt_st		rh	
								where		rh.fa_ix = fd.fa_ix	)	

;	


delete	
from		min.tr_fa_z		
from		min.tr_fa_z		fh		
where		(fh.min_mid = 'd_tr_rcpt_st_1')	
and		not exists	(	select	null	
								from		min.tr_rcpt_st		rh	
								where		rh.fa_ix = fh.fa_ix	)	

;	


commit	;	


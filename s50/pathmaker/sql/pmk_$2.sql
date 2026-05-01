delete	
from		min.df_resou_reqd_hdr		
from		min.df_resou_reqd_hdr	rrh
where		not exists (	select	null	
								from		min.df_resou_reqd		rr	
								where		(rr.resou_reqd_hdr_ix = rrh.resou_reqd_hdr_ix )
							)	
;

commit	;
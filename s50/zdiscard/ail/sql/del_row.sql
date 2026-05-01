select	*	
from		min.ti_itld		it	
where		(it.min_mid = 'd_tr_issue_detl_site_1')	
and		not exists	(	select	null	
								from		min.tr_issue_detl		id	
								where		(it.itld_ix = id.itld_ix)	
							)	
;

select	*	
from		min.ti_itld		it	
where		(it.min_mid = 'd_tr_purch_1')	
and		not exists	(	select	null	
								from		min.tr_purch_detl		pd	
								where		(it.itld_ix = pd.itld_ix)	
							)	
;

select	*	
from		min.tr_fa		fh	
where		(fh.min_mid = 'd_tr_purch_1')	
and		not exists	(	select	null	
								from		min.tr_purch		ph	
								where		(fh.fa_ix = ph.fa_ix)	
							)	
;

////=======================================================

delete	
from	min.ti_itld	
from	min.ti_itld	
where		(min.ti_itld.min_mid = 'd_tr_issue_detl_site_1')	
and		not exists	(	select	null	
								from		min.tr_issue_detl			
								where		(min.ti_itld.itld_ix = min.tr_issue_detl.itld_ix)	
							)	
;

commit	;

delete	
from	min.ti_itld	
from	min.ti_itld	
where		(min.ti_itld.min_mid = 'd_tr_purch_1')	
and		not exists	(	select	null	
								from		min.tr_purch_detl			
								where		(min.ti_itld.itld_ix = min.tr_purch_detl.itld_ix)	
							)	
;

commit	;

delete	
from	min.tr_fa_detl	
from	min.tr_fa,	
		min.tr_fa_detl	
where		(min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix)	
and		(min.tr_fa.min_mid = 'd_tr_purch_1')	
and		not exists	(	select	null	
								from		min.tr_purch			
								where		(min.tr_fa.fa_ix = min.tr_purch.fa_ix)	
							)	
;

delete	
from	min.tr_fa	
from	min.tr_fa	
where		(min.tr_fa.min_mid = 'd_tr_purch_1')	
and		not exists	(	select	null	
								from		min.tr_purch			
								where		(min.tr_fa.fa_ix = min.tr_purch.fa_ix)	
							)	
;

commit	;


//////===================================================

select	(fd.fa_ix) as fa_ix,
			max(fh.ref_no) as ref_no,	
			max(fh.fa_date) as fa_date,	
			max(fh.min_mid) as min_mid,	
			sum(fd.amt) as amt		
from		min.tr_fa		fh,	
			min.tr_fa_detl	fd	
where		(fh.fa_ix = fd.fa_ix)	
group by	fd.fa_ix	
having	amt <> 0	
;


select	*	
from		min.tr_fa			fh,	
			min.tr_fa_detl		fd,	
			(	select	(f1.fa_ix) as fa_ix,	
							sum(f1.amt) as amt	
				from		min.tr_fa_detl		f1		
				group by	f1.fa_ix	
				having	amt <> 0.00	
			)	f2		

where		(fh.fa_ix = fd.fa_ix)		
and		(fh.fa_ix = f2.fa_ix)	

;


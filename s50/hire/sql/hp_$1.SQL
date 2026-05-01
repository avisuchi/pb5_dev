//select	(ad1.agrmnt_ix) as agr_ix,
//			sum(ad1.amt) as amt
//
//from		min.tr_agrmnt_detl	ad1	
//
//where		ad1.due_dt < date('2000/04/01')		
//and		ad1.inex_ty = 'H'	
//	
//group by ad1.agrmnt_ix		
//
//;


//select	(fd.agrmnt_ix) as agr_ix,
//			max(fd.fa_date) as dt,
//			sum(fd.amt) as amt
//
//from		min.tr_fa_detl			fd,
//			(	select	(ad1.agrmnt_detl_ix) as agrmnt_detl_ix		
//				from		min.tr_agrmnt_detl	ad1
//				where		ad1.due_dt < date('2000/04/01')		
//			) ad		
//
//where		fd.agrmnt_detl_ix = ad.agrmnt_detl_ix		
//and		fd.fa_date <= date('2000/04/15')
//
//group by fd.agrmnt_ix			
//
//;




select	(rcvbl.agr_ix) as ag_ix,
			(rcvbl.amt) as rcvbl_amt,
			(rcvd.amt) as rcvd_amt		

from		(	select	(ad1.agrmnt_ix) as agr_ix,
							sum(ad1.amt) as amt
				
				from		min.tr_agrmnt_detl	ad1	
				
				where		ad1.due_dt < date('2000/04/01')		
				and		ad1.inex_ty = 'H'	
					
				group by ad1.agrmnt_ix		
			) rcvbl		
			
			left outer join		

			(	select	(fd.agrmnt_ix) as agr_ix,
							max(fd.fa_date) as dt,
							sum(fd.amt) as amt
				
				from		min.tr_fa_detl			fd,
							(	select	(ad1.agrmnt_detl_ix) as agrmnt_detl_ix		
								from		min.tr_agrmnt_detl	ad1
								where		ad1.due_dt < date('2000/04/01')		
							) ad		
				
				where		fd.agrmnt_detl_ix = ad.agrmnt_detl_ix		
				and		fd.fa_date <= date('2000/04/15')
				
				group by fd.agrmnt_ix			
			) rcvd		
			
			on	rcvbl.agr_ix = rcvd.agr_ix		

;


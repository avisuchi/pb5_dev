select	(bl.jbill_ix) as jbill_ix,
			(bl.docno) as docno,
			(bl.docdt) as docdt,
			(bl.item_amt) as item_amt,
			(bl.labour_amt) as labour_amt,
			(bl.tot_bill_amt) as tot_bill_amt,
			(co.co_title) as co_title,	
			(co.address) as co_addr,	
			(jb.job_no) as job_no,	
			(jb.job_dt) as job_dt,	
			(vh.veh_title) as veh,	
			(cu.cust_title) as cust_title,	
			(cu.cust_addr) as cust_addr,	
			(jl.slno) as slno,	
			(lb.labour_cd) as labour_cd,	
			(lb.labour_title) as labour_title,	
			(jl.amt) as amt		

from		min.df_co				co,
			min.tr_job				jb,
			min.df_veh				vh,
			min.df_cust				cu,
			min.df_labour			lb,
			min.tr_jbill			bl,	
			min.tr_jbill_labour	jl		

where		(bl.co_ix = co.co_ix)	
and		(bl.job_ix = jb.job_ix)	
and		(bl.veh_ix = vh.veh_ix)	
and		(bl.cust_ix = cu.cust_ix)	
and		(bl.jbill_ix = jl.jbill_ix)	
and		(jl.labour_ix = lb.labour_ix)	

;

	
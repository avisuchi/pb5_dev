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
			(ji.slno) as slno,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(ji.qnty) as qnty,	
			(ji.rate) as rate,	
			(ji.amt) as amt,	
			(ji.part_no) as part_no			

from		min.df_co				co,
			min.tr_job				jb,
			min.df_veh				vh,
			min.df_cust				cu,
			min.df_item				it,
			min.tr_jbill			bl,	
			min.tr_jbill_item		ji		

where		(bl.co_ix = co.co_ix)	
and		(bl.job_ix = jb.job_ix)	
and		(bl.veh_ix = vh.veh_ix)	
and		(bl.cust_ix = cu.cust_ix)	
and		(bl.jbill_ix = ji.jbill_ix)	
and		(ji.item_ix = it.item_ix)	

;

	
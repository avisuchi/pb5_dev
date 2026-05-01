select	(itld.itld_ix) as itld_itld_ix,
			(itld.item_ix) as it_ix,
			(itld.itld_dt) as docdt,
			(itld.ref_no) as docno,
			(itld.qnty) as net_qty,
			(itld.rate) as net_rt,
			(itld.value) as net_value,
			(id.qnty * -1.0) as id_qty,
			(id.rate) as id_rt,
			(id.value) as id_value,
			(id.qnty_cft * -1) as id_cft,
			(id.itld_ix) as id_itld_ix							
from	 	min.tr_issue_detl	id,
			min.ti_itld			itld					
where		itld.itld_ix = id.itld_ix	
and		itld.item_ix = 519000053696					
and		itld.qnty < 0			

;
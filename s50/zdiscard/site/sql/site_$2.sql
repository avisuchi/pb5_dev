select	(itld.itld_ix) as itld_itld_ix,
			(itld.item_ix) as it_ix,
			(itld.itld_dt) as docdt,
			(itld.ref_no) as docno,
			(itld.qnty) as net_qty,
			(itld.rate) as net_rt,
			(itld.value) as net_value,
			(pd.qnty) as pd_qty,
			(pd.rate) as pd_rt,
			(pd.value) as pd_value,
			(pd.qnty_cft) as pd_cft,
			(pd.itld_ix) as pd_itld_ix								
from	 	min.tr_purch_detl	pd,
			min.ti_itld			itld					
where		itld.itld_ix = pd.itld_ix	
and		itld.item_ix = 519000053696					
and		itld.qnty > 0			

;
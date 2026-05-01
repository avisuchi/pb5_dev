select	(item.qlty_cd) as item_cd,
			max(item.qlty_title) as item_title,
			sum(itld.qnty) as item_stock					

from		min.df_qlty		item,
			min.ti_itld		itld		

where		(item.qlty_ix = itld.item_ix)	
and		(item.qlty_cd = 'SSSFP000A')
group by item.qlty_cd	

;
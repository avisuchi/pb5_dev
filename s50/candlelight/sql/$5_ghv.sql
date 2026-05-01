select item_title, itld_dt, ref_no, qnty, narration 
	from min.ti_itld, min.df_item
	where ti_itld.item_ix = df_item.item_ix
	and itld_dt >= date('1999/06/16');




//select	count(*)		
//from		min.tr_issue_detl		id		
//;

//select	count(*),
//			ti.min_mid				
//from		min.ti_itld					ti		
//group by	ti.min_mid				
//;

//select	count(*)		
//from		min.tr_issue_detl		id,	
//			min.ti_itld				ti				
//where		id.itld_ix = ti.itld_ix		
//and		ti.qnty > 0		
//;

//select	count(*)		
//from		min.ti_itld				ti				
//where		ti.min_mid = 'd_tr_issue_detl_1'				
//and		ti.qnty > 0		
//;

//update	min.ti_itld 	
//set		min.ti_itld.qnty = (min.ti_itld.qnty) * -1,
//			min.ti_itld.value = (min.ti_itld.value) * -1		
//where		min.ti_itld.min_mid = 'd_tr_issue_detl_1'		
//and		min.ti_itld.qnty > 0		
//;

//commit ;	

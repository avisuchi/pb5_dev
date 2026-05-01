// Food Cost Analysis Report - SQL

//select		i.item_cd as it_cd,
//				i.item_title as it_nm,
//				sum(bd.item_qnty) as it_qty,
//				max(r.costing_rate * r.item_rate / 100) as cost_rate,
//				sum(bd.item_qnty * (r.costing_rate * r.item_rate / 100)) as cost_amt  	 
//				 	
//from			min.tr_bill 				bh		,
//				min.df_inv_item 			i		,
//				min.df_item_rate 			r		, 	 
//				min.tr_bill_detl 			bd    
//
//where			bh.bill_ix = bd.bill_ix 
//and			bd.rate_ix = r.rate_ix
//and			r.item_ix = i.item_ix  
//and			bh.bill_date >= date( '1999-04-01' ) 
//and			bh.bill_date <= date( '1999-04-30' ) 
//group by		it_cd, it_nm
//;

//select		max(dateformat(bh.bill_date, 'Mmm-YY')) as mnth,
//				i.item_cd as it_cd,
//				i.item_title as it_nm,
//				sum(bd.item_qnty) as it_qty,
//				max(r.costing_rate * r.item_rate / 100) as cost_rate,
//				sum(bd.item_qnty * (r.costing_rate * r.item_rate / 100)) as cost_amt  	 
//				 	
//from			min.tr_bill 				bh		,
//				min.df_inv_item 			i		,
//				min.df_item_rate 			r		, 	 
//				min.tr_bill_detl 			bd    
//
//where			bh.bill_ix = bd.bill_ix 
//and			bd.rate_ix = r.rate_ix
//and			r.item_ix = i.item_ix  
//and			bh.bill_date >= date( '1999-02-01' ) 
//and			bh.bill_date <= date( '1999-09-30' ) 
//group by		month(bh.bill_date), it_cd, it_nm
//;


//select		max(dateformat(bh.bill_date, 'Mmm-YY')) as mnth,
//				sum(bd.item_qnty) as it_qty,
//				max(r.costing_rate * r.item_rate / 100) as cost_rate,
//				sum(bd.item_qnty * (r.costing_rate * r.item_rate / 100)) as cost_amt  	 
//				 	
//from			min.tr_bill 				bh		,
//				min.df_inv_item 			i		,
//				min.df_item_rate 			r		, 	 
//				min.tr_bill_detl 			bd    
//
//where			bh.bill_ix = bd.bill_ix 
//and			bd.rate_ix = r.rate_ix
//and			r.item_ix = i.item_ix  
//and			bh.bill_date >= date( '1999-02-01' ) 
//and			bh.bill_date <= date( '1999-09-30' ) 
//group by		month(bh.bill_date)  
//;


//select		i.item_cd,
//				i.item_title,
//				td.qnty,
//				td.rate,
//				td.value
//
//from			min.df_item i,
//				min.ti_itld td,
//				min.tr_issue ish,
//				min.tr_issue_detl isd
//
//where			ish.issue_ix = isd.issue_ix
//and			i.item_ix = td.item_ix
//and			td.ref_ix = isd.issue_detl_ix
//;


select		max(dateformat(bh.bill_date, 'Mmm-YY')) as mnth,
				k.kitchen_cd,
				k.kitchen_title,
				sum(bd.item_qnty) as it_qty,
				max(r.costing_rate * r.item_rate / 100) as cost_rate,
				sum(bd.item_qnty * (r.costing_rate * r.item_rate / 100)) as cost_amt  	 
				 	
from			min.tr_bill 				bh		,
				min.df_inv_item 			i		,
				min.df_item_rate 			r		, 	 
				min.tr_bill_detl 			bd    ,
				min.df_kitchen				k  

where			bh.bill_ix = bd.bill_ix 
and			bd.rate_ix = r.rate_ix
and			r.item_ix = i.item_ix  
and			i.kitchen_ix = k.kitchen_ix 
and			bh.bill_date >= date( '1999-02-01' ) 
and			bh.bill_date <= date( '1999-09-30' ) 

group by		k.kitchen_cd,
				k.kitchen_title,
				month(bh.bill_date)  
;

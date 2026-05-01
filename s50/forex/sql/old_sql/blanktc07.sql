//select 	currency_cd,
//			tc_preffix, 
//			tc_fr_no, 
//			tc_to_no, 
//			tc_denomination,
//			tc_qnty
//	from min.tr_sale_detl sd,
//			min.df_currency dc
//	where sd.currency_ix = dc.currency_ix and
//			tc_cn = 'TC'
//;
//
select 	/*tn.tc_preffix,tn.tc_fr_no,tn.tc_to_no,*/tn.tc_denomination,tn.tc_qnty,
			/*sd.tc_preffix,sd.tc_fr_no,sd.tc_to_no,*/sd.tc_denomination,sd.tc_qnty
	from 	min.df_tcno tn,
			min.tr_sale_detl sd

   where	( sd.tc_preffix = tn.tc_preffix ) and  
         ( sd.tc_fr_no >= tn.tc_fr_no ) and  
         ( sd.tc_fr_no <= tn.tc_to_no ) and  
         ( sd.tc_to_no >= tn.tc_fr_no ) and  
         ( sd.tc_to_no <= tn.tc_to_no )
;
 
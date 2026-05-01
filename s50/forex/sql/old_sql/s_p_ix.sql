select min.tr_sale_detl.purch_detl_ix,min.tr_purch.docno,min.tr_sale.docno
from min.tr_sale_detl,min.tr_purch_detl,min.tr_purch,min.tr_sale
where min.tr_sale_detl.purch_detl_ix = min.tr_purch_detl.purch_detl_ix and
		min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix and
		min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix and
		min.tr_purch.purch_type = 'R'
;

//select min.tr_purch_detl.sale_detl_ix,min.tr_sale.docno
//from min.tr_sale_detl,min.tr_purch_detl,min.tr_sale
//where min.tr_purch_detl.sale_detl_ix = min.tr_sale_detl.sale_detl_ix and
//		min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix and
//		min.tr_sale.sale_type = 'U'
//;

//select min.tr_purch_detl.sale_detl_ix,docno,min.tr_sale_detl.sale_detl_ix
////into :ld_sale_detl_ix
//from 		min.tr_sale_detl,
//		 	min.tr_sale,
//			min.tr_purch_detl
//where 	( min.tr_purch_detl.tc_preffix = min.tr_sale_detl.tc_preffix ) and  
//         ( min.tr_purch_detl.tc_fr_no >= min.tr_sale_detl.tc_fr_no ) and  
//         ( min.tr_purch_detl.tc_fr_no <= min.tr_sale_detl.tc_to_no ) and  
//         ( min.tr_purch_detl.tc_to_no >= min.tr_sale_detl.tc_fr_no ) and  
//         ( min.tr_purch_detl.tc_to_no <= min.tr_sale_detl.tc_to_no ) and
//			( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and
//			( min.tr_sale.sale_type <> 'U') and
//			( min.tr_sale_detl.tc_cn = 'TC' )
//;

//select min.tr_purch_detl.purch_detl_ix
////into :ld_purch_detl_ix
//from min.tr_purch_detl,min.tr_purch,min.tr_sale_detl
//where 	min.tr_purch_detl.purch_detl_ix = min.tr_sale_detl.sale_detl_ix and
////			( min.tr_sale_detl.tc_preffix = min.tr_purch_detl.tc_preffix ) and  
////         ( min.tr_sale_detl.tc_fr_no >= min.tr_purch_detl.tc_fr_no ) and  
////         ( min.tr_sale_detl.tc_fr_no <= min.tr_purch_detl.tc_to_no ) and  
////         ( min.tr_sale_detl.tc_to_no >= min.tr_purch_detl.tc_fr_no ) and  
////         ( min.tr_sale_detl.tc_to_no <= min.tr_purch_detl.tc_to_no ) and
//			( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and
//			( min.tr_purch.purch_type = 'R' )
//;
//

select sale_detl_ix,docno,slno
from min.tr_purch_detl,min.tr_purch
where 	( 'RB' = min.tr_purch_detl.tc_preffix ) and  
         ( '224784695' >= min.tr_purch_detl.tc_fr_no ) and  
         ( '224784695' <= min.tr_purch_detl.tc_to_no ) and  
         ( '224784704' >= min.tr_purch_detl.tc_fr_no ) and  
         ( '224784704' <= min.tr_purch_detl.tc_to_no ) and
			( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and
			( min.tr_purch.purch_type = 'R' )
;    		  
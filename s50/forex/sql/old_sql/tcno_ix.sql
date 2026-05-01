update min.tr_sale_detl
set tcno_ix = tc.tcno_ix
					from 	min.df_tcno tc,
							min.tr_sale_detl sd,
							min.tr_sale sh
					where 	( sd.tc_preffix = tc.tc_preffix ) and  
								( sd.tc_fr_no >= tc.tc_fr_no ) and  
								( sd.tc_fr_no <= tc.tc_to_no ) and
								( sd.currency_ix = tc.currency_ix ) and
								( sd.sale_ix = sh.sale_ix ) and
								( sh.sale_type in ('G','S') )
;

//select tc.tcno_ix
//					from 	min.df_tcno tc,
//							min.tr_sale_detl sd,
//							min.tr_sale sh
//					where 	( sd.tc_preffix = tc.tc_preffix ) and  
//								( sd.tc_fr_no >= tc.tc_fr_no ) and  
//								( sd.tc_fr_no <= tc.tc_to_no ) and
//								( sd.currency_ix = tc.currency_ix ) and
//								( sd.sale_ix = sh.sale_ix ) and
//								( sh.sale_type in ('G','S') )
//;
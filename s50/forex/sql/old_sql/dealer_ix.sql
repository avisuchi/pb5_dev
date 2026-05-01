//update min.tr_purch
//set dealer_ix = cust_ix
//					from min.tr_purch
//					where cust_ix = (select ac_ix
//										from min.df_ac
//										where ac_type in ('F','R','D') and
//											cust_ix = ac_ix)
//;
//
//  SELECT min.df_ac.ac_title,min.df_ac.ac_ix  
//    FROM {oj min.df_ac  LEFT OUTER JOIN min.tr_sale  ON min.df_ac.ac_ix = min.tr_sale.agent_ix}  
//   WHERE min.df_ac.ac_type in ('F','D','R')    
//;

//update min.tr_purch
//set cust_ix = null
//					from min.tr_purch
//					where cust_ix = (select ac_ix
//										from min.df_ac
//										where ac_type in ('F','R','D') and
//											cust_ix = ac_ix)
//;


//update min.tr_sale
//set dealer_ix = cust_ix
//					from min.tr_sale
//					where cust_ix = (select ac_ix
//										from min.df_ac
//										where ac_type in ('F','R','D') and
//											cust_ix = ac_ix)
//;
//

update min.tr_sale
set cust_ix = null
					from min.tr_sale
					where cust_ix = (select ac_ix
										from min.df_ac
										where ac_type in ('F','R','D') and
											cust_ix = ac_ix)
;

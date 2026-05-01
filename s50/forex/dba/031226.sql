// Added six columns to tmp_daily_summ table.
alter table min.tmp_daily_summ add ( curry_purch_fr numeric(15,2), curry_sale_fr numeric(15,2) );  

alter table min.tmp_daily_summ add op_sale_pub numeric(15,2);  
alter table min.tmp_daily_summ add op_tc_remt numeric(15,2);  
alter table min.tmp_daily_summ add sale_pub numeric(15,2);  
alter table min.tmp_daily_summ add tc_remt numeric(15,2);  
alter table min.tr_purch_detl add bank_ac_ix numeric(18,0) 
													references min.df_ac(ac_ix);
 

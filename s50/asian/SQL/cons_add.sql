alter table min.tr_cons add(consignee_adv_amt numeric (12,2),
									 consignee_fa_ix numeric (18,0) references min.tr_fa (fa_ix));

alter table min.tr_cons add(consignee_adj_ix numeric (18,0));


alter table min.tr_cons add(consiadv_ac_ix numeric (18,0) references min.df_ac (ac_ix));
alter table min.tr_cons_detl add(consiadv_ac_ix numeric (18,0) references min.df_ac (ac_ix));

alter table min.tr_cons_detl add(tds_amt numeric (10,2) ,
											other_chrg_amt numeric (10,2),
											other_chrg_desc varchar(100));

alter table min.tr_cons add(g_amt_party numeric (12,2),
									 g_amt_self numeric (12,2));

alter table min.tr_cons add(adv_other_chrg_amt numeric (12,2),
									adv_tds_amt numeric (12,2));

alter table min.tr_pmnt_adv add(									other_chrg_amt numeric (10,2));
alter table min.tr_pmnt_adv_detl add(									other_chrg_amt numeric (10,2),
											other_chrg_desc varchar(100));

alter table min.tr_cons add(detention_remark varchar(100),
									 fine_remark varchar(100));
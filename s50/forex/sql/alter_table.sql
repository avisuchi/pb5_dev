//alter table min.df_tcno modify tc_preffix null;

//alter table min.tr_sale add pymnt_mode varchar(10);
//alter table min.tr_purch add pymnt_mode varchar(10);


alter table min.tr_sale add agent_fa_ix numeric(18,0);
alter table min.tr_purch add agent_fa_ix numeric(18,0);
alter table min.df_currency add (tc_remit_ac_ix numeric(18,0) NULL references min.df_ac(ac_ix));		
alter table min.df_currency add (tc_surr_ac_ix 	numeric(18,0) NULL references min.df_ac(ac_ix));		
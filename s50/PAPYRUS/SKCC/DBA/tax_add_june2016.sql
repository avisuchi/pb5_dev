alter table min.df_st add(tax1_title varchar(100),
								  tax2_title varchar(100),
								  tax3_title varchar(100),
								  tax1_amt numeric(10,2),
								  tax2_amt numeric(10,2),
								  tax3_amt numeric(10,2));

alter table min.df_st add(tax1_ac_ix numeric(18,0)  references min.df_ac(ac_ix));
alter table min.df_st add(tax2_ac_ix numeric(18,0)  references min.df_ac(ac_ix));
alter table min.df_st add(tax3_ac_ix numeric(18,0)  references min.df_ac(ac_ix));


alter table min.tr_drnt add(								  tax1_amt numeric(10,2),
								  tax2_amt numeric(10,2),
								  tax3_amt numeric(10,2));
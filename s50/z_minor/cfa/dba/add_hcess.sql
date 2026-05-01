alter table min.tr_inv add (hcess_rt numeric (12,2),
									 hcess_amt numeric (12,2));

alter table min.df_template add (hcess_rt numeric (12,2));

alter table min.tr_job add (tt_no varchar(50),
									 tt_dt date);


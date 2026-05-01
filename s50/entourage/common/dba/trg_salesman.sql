alter table min.df_py_emp add(trg_fr_dt date,
										trg_to_dt date,
										trg_no_room numeric(8,0),
										trg_amt_room numeric(10,2),
										trg_amt_bnq numeric(10,2));


update min.df_py_emp
set trg_no_room = 0,
	 trg_amt_room = 0,
	 trg_amt_bnq = 0
;

commit
;
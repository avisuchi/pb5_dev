//cargo

alter table min.tr_cons add(serv_chrg numeric(10,2),
									serv_tax_per numeric(10,2),
									serv_tax_amt numeric(10,2),
									serv_tax_ac_ix numeric(18,0));
;

alter table min.tr_cons add (FOREIGN KEY ac_ix(serv_tax_ac_ix) REFERENCES min.df_ac ON DELETE  RESTRICT) ;


update min.tr_cons
set serv_chrg = 0 ,
	serv_tax_per  = 0,
	serv_tax_amt = 0
;
commit
;

alter table min.tr_cons add(to_bill_ac_ix numeric(18,0));
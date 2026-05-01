alter table min.df_tds_surch add(co_cess_rt numeric(7,2),
											nco_cess_rt numeric(7,2),
											firm_cess_rt numeric(7,2));

alter table min.tr_cons add(frght_cess_amt numeric(9,2),
									frght_tot_adv_cess numeric(9,2));		

alter table min.tr_pmnt_adv add(tot_cess_tds_amt numeric(9,2));		


alter table min.tr_pmnt_adv_detl add(cess_tds_amt numeric(9,2));		


alter table min.df_destination add(lot_no varchar(50));
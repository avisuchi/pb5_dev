alter table min.tr_gnb_spch add(tot_yn varchar2(10),tot_perc number(10,2));

alter table min.tr_gnb_spbl add(tot_perc number(10,2),t_o_t_amt number(10,2));

alter table min.tr_gnb_w_wsbl add(tot_yn varchar2(10),tot_perc number(10,2),
											 t_o_t_amt number(10,2));

alter table min.tr_gnb_w_wsbl add(rjob_type varchar2(15));

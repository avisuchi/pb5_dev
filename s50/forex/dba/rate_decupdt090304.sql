

alter table min.tr_purch_detl modify exrate_purch numeric(10,6);
alter table min.tr_surdr_detl modify exrate_surdr numeric(10,6);
alter table min.df_currency_exrate modify exrate_purch numeric(10,6);
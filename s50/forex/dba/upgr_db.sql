alter table min.tr_sale modify tds_perc numeric(9,3);

alter table min.tr_purch modify tds_perc numeric(9,3);

alter table min.df_ac modify tds_perc numeric(9,3);

alter table min.df_currency add (iso_code varchar(3),fi_type varchar(3));

alter table min.tr_remit add tracking_no varchar(8) ;

INSERT INTO min.menu VALUES (
	11000,
	NULL,
	'Transfer Data ( Ess)',
	NULL,
	'w_xf_ess_data',
	NULL,
	'90');
INSERT INTO minsys.min_const VALUES (
	11000,
	' ',
	'selling_outlet_no',
	'91161421',
	NULL,
	NULL,
	NULL);
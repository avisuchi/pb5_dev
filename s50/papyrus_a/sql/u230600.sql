alter table min.df_qlty add(add_pack_rate_pmt numeric(10,2));
alter table min.tr_inv_item add(add_pack_rate numeric(10,2),
							add_pack_amt numeric(10,2));

update min.df_qlty set add_pack_rate_pmt = 0 ;

INSERT INTO min.menu VALUES (
	150,
	2,
	'Quality Price Changing',
	NULL,
	'w_df_qlty_price_1',
	NULL,
	NULL);

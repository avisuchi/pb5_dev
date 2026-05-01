alter table min.tr_sale add(ship_to_ix numeric(18,0),
									 chal_no varchar(50),
									 transporter varchar(500));
alter table min.tr_sale add (foreign key shipto_fk (ship_to_ix)	references min.df_ac (ac_ix));				
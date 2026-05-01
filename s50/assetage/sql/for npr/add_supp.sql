alter table min.df_asset add(supp_add varchar(200),
										vat_no varchar(20),
										tax_amt numeric(10,2));

alter table min.df_asset_addcost add(tax_amt numeric(10,2));
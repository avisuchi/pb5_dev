alter table min.df_contract add(days_4 numeric(6,0),
										  days_5 numeric(6,0),
										  prate_4 numeric(10,2),
										  prate_5 numeric(10,2));


alter table min.df_destination add(contract_ix numeric(18,0));
alter table	 min.df_destination
	add foreign key fk_contract_ix (contract_ix)	
		references min.df_contract (contract_ix)			
			on delete restrict	;

alter table min.df_destination add(lot_1 varchar(50));
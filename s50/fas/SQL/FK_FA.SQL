alter table min.tr_fa
drop foreign key vehicle_ix;

alter table	 min.tr_fa
	add foreign key fk_vehicle_ix (vehicle_ix)	
		references min.df_vehicle (vehicle_ix)			
			on delete restrict	;



alter table min.tr_prof_inv				 
add 
(	
	contract_ix			numeric(18,0)									
);

alter table	 min.tr_prof_inv	
	add foreign key pinv_contr_fk (contract_ix)	
		references min.tr_contract (contract_ix)			
			on delete restrict	;




alter table min.tr_inv				 
add 
(	
	contract_ix			numeric(18,0)									
);

alter table	 min.tr_inv	
	add foreign key inv_contr_fk (contract_ix)	
		references min.tr_contract (contract_ix)			
			on delete restrict	;


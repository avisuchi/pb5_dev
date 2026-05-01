

//16th may 2003

alter table	min.tr_inv					
add	
(	
	tot_asses_amt				numeric(12,2)				,					
	tot_excise_amt				numeric(12,2)				,					
	tot_net_sale_amt			numeric(12,2)				,
	gatepass_no					varchar(20)					,	
	gatepass_dt					date								
);	

		
alter table	min.tr_inv_detl					
add	
(	
	asses_rate					numeric(12,2)				,					
	asses_amt					numeric(12,2)				,					
	excise_rate					numeric(12,2)				,					
	excise_amt					numeric(12,2)				,					
	net_sale_amt				numeric(12,2)							
);	

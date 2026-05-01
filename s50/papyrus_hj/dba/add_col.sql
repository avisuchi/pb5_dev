

//alter table	min.tr_inchal_st			
//add	
//(	
//	pmparty_ix	numeric(18,0)		
//);
//
//alter table	min.tr_inchal_st			
//	add	foreign key inchal_pmparty_fk (pmparty_ix)	
//		references min.df_pmparty (pmparty_ix)		
//;



//////27th nov 2001
//
//alter table	min.tr_cenvat			
//add	
//(	
//	sir_date			date					,
//	order_no			varchar(50)			,
//	order_date		date					
//);



//////12th nov 2003
//
//alter table	min.tr_inv_mill_detl			
//add	
//(	
//	wastage			numeric(12,2)		
//);
//


////05th dec 2003

alter table	min.tr_inv_detl			
add	
(	
	tare_wt			numeric(12,2)		
);

alter table	min.tr_inv_mill_detl			
add	
(	
	qlty_ix			numeric(18,0)		
);


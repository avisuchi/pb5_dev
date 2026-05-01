//	//		Travel - Capital Travel		//	//



////29th Aug 2003	
//
//alter table	min.df_rate		
//add	
//(	
//	adv_ac_ix					numeric(18,0)				
//);		
//
//
//alter table min.df_rate
//	add foreign key rt_advac_fk (adv_ac_ix)	
//		references min.df_ac (ac_ix)
//;


//20th Sep 2003	

alter table	min.tr_tkt		
add	
(	
	canc_chrg_ac_ix	numeric(18,0)									
);		



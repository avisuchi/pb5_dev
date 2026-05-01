//	//		Cargo - Capital Cargo service		//	//



////27th Sep 2003	
//
//alter table	min.tr_cons		
//add	
//(	
//	paid_ac_ix 			numeric(18,0)											,
//	to_pay_ac_ix 		numeric(18,0)											,
//	city_ac_ix 			numeric(18,0)											
//);		
//
//
//alter table	min.tr_cons		
//	add foreign key cn_paid_ac_fk (paid_ac_ix)	
//		references min.df_ac (ac_ix)			
//;
//
//alter table	min.tr_cons		
//	add foreign key cn_to_pay_ac_fk (to_pay_ac_ix)	
//		references min.df_ac (ac_ix)	
//;	
//
//alter table	min.tr_cons		
//	add foreign key cn_city_ac_fk (city_ac_ix)	
//		references min.df_ac (ac_ix)				
//;
//
//
//alter table	min.tr_dely		
//add	
//(	
//	city_ac_ix 			numeric(18,0)											
//);		
//
//alter table	min.tr_dely		
//	add foreign key dely_city_ac_fk (city_ac_ix)		
//		references min.df_ac (ac_ix)				
//;


alter table	min.tr_dely		
add	
(	
	manifest_detl_ix 			numeric(18,0)											
);		

alter table	min.tr_dely		
	add foreign key dely_md_fk (manifest_detl_ix)		
		references min.tr_manifest_detl (manifest_detl_ix)				
;

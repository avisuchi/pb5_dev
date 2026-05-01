//	//		Fixed Assets Depreciation		//	//


////21st Sep 2001
//
//alter table	min.df_asset		
//add	
//(	
//	it_asset_gr_ix				numeric(18,0)				,	
//	curr_location_ix			numeric(18,0)			
//);		
//
//
//alter table	min.df_asset_addcost	
//add	
//(	
//	revalue_yn			varchar(3)				
//);		
//

//28st Sep 2001

alter table	min.tr_asset_it_depr_trn	
add	
(	
	trn_dt			date				
);		

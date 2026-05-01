

alter table	 min.tr_daily_wkg	
	add foreign key dw_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;

alter table	 min.tr_daily_wkg	
	add foreign key dw_it_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;

alter table	 min.tr_daily_wkg	
	add foreign key dw_ba_fk (borr_area_ix)	
		references min.df_borr_area (borr_area_ix)			
			on delete restrict	;

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;	

alter table	 min.tr_issue_detl			
	add foreign key id_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;	

alter table	 min.df_item			
	add foreign key item_itgr_fk (item_gr_ix)	
		references min.df_item_gr (item_gr_ix)			
			on delete restrict	;	

alter table	 min.tr_act_compl	
	add foreign key actcompl_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;	



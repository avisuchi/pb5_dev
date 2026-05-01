////// //	SQL For data xfer from OLD -->> NEW AssetAge	// //	
//////----------------------------------------------------//
//////		Data INSERT	//



//Location Data Xfer

truncate table	min.df_location_xf	;

insert into		min.df_location_xf
(			min_mid					,
			min_stat					,
			location_ix				,
			location_cd				,
			location_title			,
			notes						,
			location_site				
)				
select	min_mid					,
			min_stat					,
			location_ix				,
			location_cd				,
			location_title			,
			notes						,
			location_site								
from		min.df_location
;

commit ;	



//Asset Group Data Xfer

truncate table	min.df_asset_gr_xf	;

insert into		min.df_asset_gr_xf
(	
			min_mid					,
			min_stat					,
			asset_gr_ix				,
			asset_gr_cd				,
			asset_gr_title			,
			asset_gr_type			,
			asset_gr_categ			,
			depr_method				,
			depr_rt					,
			notes					
)
select	min_mid					,
			min_stat					,
			asset_gr_ix				,
			asset_gr_cd				,
			asset_gr_title			,
			asset_gr_type			,
			asset_gr_categ			,
			depr_method				,
			depr_rt					,
			notes								
from		min.df_asset_gr	
;

commit ;	


update	min.df_asset_gr_xf	
set		depr_basis = 'P',	
			resi_value_rt = 5.00,	
			est_life = 1	
;	

commit	;	



//Asset Data Xfer

truncate table	min.df_asset_xf	;

insert into		min.df_asset_xf
(	
			min_mid					,
			min_stat					,
			asset_ix					,
			asset_cd					,
			asset_title				,
			co_ix						,
			acyear_ix				,
			asset_gr_ix				,
			location_ix				,
			inv_no					,
			inv_dt					,
			manufacturer			,
			supplier					,
			purch_dt					,
			instal_dt				,
			curr_ins_policy_no	,
			prev_ins_policy_no	,
			guarentee				,
			drive						,
			hp							,
			is_new					,
			inv_amt					,
			freight_amt				,
			insurance_amt			,
			st_amt					,
			oct_amt					,
			excise_amt				,
			custom_amt				,
			instal_amt				,
			oth_amt					,
			total_amt				,
			sale_dt					,
			sale_amt					,
			disposal_reason		,
			in_stock					,
			notes						,
			it_asset_gr_ix			,
			curr_location_ix						
 )
select	min_mid					,
			min_stat					,
			asset_ix					,
			asset_cd					,
			asset_title				,
			co_ix						,
			acyear_ix				,
			asset_gr_ix				,
			location_ix				,
			inv_no					,
			inv_dt					,
			manufacturer			,
			supplier					,
			purch_dt					,
			instal_dt				,
			curr_ins_policy_no	,
			prev_ins_policy_no	,
			guarentee				,
			drive						,
			hp							,
			is_new					,
			inv_amt					,
			freight_amt				,
			insurance_amt			,
			st_amt					,
			oct_amt					,
			excise_amt				,
			custom_amt				,
			instal_amt				,
			oth_amt					,
			total_amt				,
			sale_dt					,
			sale_amt					,
			disposal_reason		,
			in_stock					,
			notes						,
			it_asset_gr_ix			,
			curr_location_ix						
from		min.df_asset
;

commit ;


update	min.df_asset_xf	
set		ca_asset_gr_ix = asset_gr_ix,	
			org_location_ix = location_ix,	
			asset_ty = hp,
			tot_amt = total_amt		
;	

commit	;	



//Asset Addcost Data Xfer

truncate table	min.df_asset_addcost_xf	;

insert into		min.df_asset_addcost_xf	
(	
			addcost_ix				,
			asset_ix					,
			slno						,
			ref_no					,
			ref_dt					,
			add_amt					,
			narration				,
			notes						,
			revalue_yn				,
			depr_method				,
			depr_rt		 			,
			depr_amt					,
			depr_basis				,
			exp_dt					,
			depr_fully_yn			,	
			resi_value_rt			,
			resi_value_amt			,
			multi_shift																
)
select	0,
			ast.asset_ix,
			1,
			ast.inv_no,
			ast.instal_dt,
			ast.total_amt,	
			null,
			null,	
			'N',
			asg.depr_method,
			asg.depr_rt,
			0,
			null,
			date(null),
			'N',
			0,
			0,
			'N'	
from		min.df_asset_gr_xf	asg,	
			min.df_asset_xf		ast	
where		(asg.asset_gr_ix = ast.asset_gr_ix)
;

commit ;


update	min.df_asset_addcost_xf	
set		depr_basis = 'P'	
where		( (depr_basis is null) or (depr_basis = '') )	
;

commit	;	



//Asset Addcost PKey Update

update	min.df_asset_addcost_xf	
set		addcost_ix = 100020001 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( addcost_ix )	
								from		min.df_asset_addcost_xf
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;


update	min.df_asset_addcost_xf	
set		resi_value_rt = 5.00,
			resi_value_amt = add_amt * ( 5.00 / 100.00 )	 		
;	

commit	;	


//Asset Location Data Xfer

truncate table	min.df_asset_loc_xf	;

insert into		min.df_asset_loc_xf
(	
			asset_loc_ix			,
			asset_ix					,
			slno						,
			xfer_dt					,
			location_ix				,
			narration				,
			notes										
)
select	0,
			ast.asset_ix,
			1,
			ast.instal_dt,
			ast.curr_location_ix,
			null,
			null	
from		min.df_asset_xf		ast	
;

commit	;



//Asset Location PKey Update

update min.df_asset_loc_xf set asset_loc_ix = 100021500 + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( asset_loc_ix ) from min.df_asset_loc_xf )
	 where upper(seq_name) = upper('site_seq') ;

commit	;



//Asset Depreciation Gen. (C.A.) Data Xfer

truncate table	min.tr_asset_depr_xf	;

insert into		min.tr_asset_depr_xf
(	
			min_mid					,
			min_stat					,
			depr_ix					,
			co_ix						,
			acyear_ix				,
			asset_gr_ix				,
			ref_no					,
			ref_dt					,
			tot_depr_amt			,
			asset_gr_type			,
			narration				,
			notes						,
			day_nos									
)
select	min_mid,
			min_stat,
			depr_ix,
			co_ix,
			acyear_ix,
			asset_gr_ix,
			ref_no,
			ref_dt,
			tot_depr_amt,
			asset_gr_type,
			narration,
			notes,
			0	

from		min.tr_asset_depr
;

commit	;



//Asset Depreciation Gen. (C.A.) Details Data Xfer

truncate table	min.tr_asset_depr_detl_xf	;

insert into		min.tr_asset_depr_detl_xf
(	
			depr_detl_ix			,
			depr_ix					,
			slno						,
			asset_ix					,
			location_ix				,
			last_gen_dt				,
			gen_dt					,
			op_value					,
			depr_rt					,
			depr_amt					,
			clos_value				,
			narration				,
			notes						,
			co_ix		  			 	,
			acyear_ix   			,
			asset_gr_ix 		  	,
			addcost_ix				,
			disposal_ix				,
			cost_ix			   	,
			depr_method				,
			depr_basis				,
			day_nos					,
			op_wdv_amt				,  
			depr_ba					,
			clo_wdv_amt				,  
			revalue_yn				,	
			depr_fully_yn			,	
			row_type																		
)
select	asd.depr_detl_ix,
			asd.depr_ix,
			asd.slno,
			asd.asset_ix,
			asd.location_ix,
			asd.last_gen_dt,
			asd.gen_dt,
			asd.op_value,
			asd.depr_rt,
			asd.depr_amt,
			asd.clos_value,
			asd.narration,
			asd.notes,	
			ash.co_ix,
			ash.acyear_ix,
			ast.asset_gr_ix,	
			adc.addcost_ix,
			null,
			null,
			adc.depr_method,	
			adc.depr_basis,	
			0,
			asd.op_value,  
			asd.op_value,
			asd.clos_value,  
			'N',	
			'N',	
			'A'					

from		min.df_asset					ast,	
			min.df_asset_addcost_xf		adc,	
			min.tr_asset_depr				ash,
			min.tr_asset_depr_detl		asd	
where		(asd.depr_ix = ash.depr_ix)
and		(asd.asset_ix = ast.asset_ix)		
and		(asd.asset_ix = adc.asset_ix)		
;

commit	;




alter table  min.df_location  rename  df_location_old    ;

alter table  min.df_asset_gr  rename  df_asset_gr_old    ;

alter table  min.df_asset  rename  df_asset_old    ;

alter table  min.df_asset_addcost  rename  df_asset_addcost_old    ;

alter table  min.df_asset_loc  rename  df_asset_loc_old    ;

alter table  min.tr_asset_depr  rename  tr_asset_depr_old    ;

alter table  min.tr_asset_depr_detl  rename  tr_asset_depr_detl_old    ;



////--------------------------------------------------------


//Location Info.

truncate table	min.df_location	;

insert into		min.df_location
(			min_mid					,
			min_stat					,
			location_ix				,
			location_cd				,
			location_title			,
			location_site			,	
			notes						
)				
select	min_mid					,
			min_stat					,
			location_ix				,
			location_cd				,
			location_title			,
			location_site			,
			notes						
from		min.df_location_xf
;

commit ;	



//Asset Group Info.

truncate table	min.df_asset_gr	;

insert into		min.df_asset_gr
(	
			min_mid					,
			min_stat					,
			asset_gr_ix				,
			asset_gr_cd				,
			asset_gr_title			,
			asset_gr_type			,
			asset_gr_categ			,
			depr_method				,
			depr_rt					,
			depr_basis				,
			resi_value_rt			,
			est_life		 			,
			multi_shift				,
			notes					
)
select	min_mid					,
			min_stat					,
			asset_gr_ix				,
			asset_gr_cd				,
			asset_gr_title			,
			asset_gr_type			,
			asset_gr_categ			,
			depr_method				,
			depr_rt					,
			depr_basis				,
			resi_value_rt			,
			est_life		 			,
			multi_shift				,
			notes								
from		min.df_asset_gr_xf	
;

commit	;	


update	min.df_asset_gr	
set		multi_shift = 'N'	
;	

commit	;	



//Asset Info.

truncate table	min.df_asset	;

insert into		min.df_asset
(	
			min_mid					,
			min_stat					,
			asset_ix					,
			asset_cd					,
			asset_title				,
			co_ix						,
			acyear_ix				,
			ca_asset_gr_ix			,
			it_asset_gr_ix			,
			org_location_ix		,
			inv_no					,
			inv_dt					,
			purch_dt					,
			instal_dt				,
			manufacturer			,
			supplier					,
			guarentee				,
			is_new					,
			asset_ty					,
			tot_amt					,
			cost_ix  				,
			narr						,
			notes						
 )
select	min_mid					,
			min_stat					,
			asset_ix					,
			asset_cd					,
			asset_title				,
			co_ix						,
			acyear_ix				,
			ca_asset_gr_ix			,
			it_asset_gr_ix			,
			org_location_ix		,
			inv_no					,
			inv_dt					,
			purch_dt					,
			instal_dt				,
			manufacturer			,
			supplier					,
			guarentee				,
			is_new					,
			asset_ty					,
			tot_amt					,
			cost_ix  				,
			narr						,
			notes						
from		min.df_asset_xf
;

commit ;



//Asset Addcost 

truncate table	min.df_asset_addcost	;

insert into		min.df_asset_addcost	
(	
			addcost_ix				,
			asset_ix					,
			slno						,
			ref_no					,
			ref_dt					,
			add_amt					,
			depr_method				,
			depr_rt		 			,
			depr_amt					,
			depr_basis				,
			exp_dt					,
			depr_fully_yn			,	
			revalue_yn				,
			resi_value_rt			,
			resi_value_amt			,
			narration				,
			multi_shift				,
			notes						
)
select	addcost_ix				,
			asset_ix					,
			slno						,
			ref_no					,
			ref_dt					,
			add_amt					,
			depr_method				,
			depr_rt		 			,
			depr_amt					,
			depr_basis				,
			exp_dt					,
			depr_fully_yn			,	
			revalue_yn				,
			resi_value_rt			,
			resi_value_amt			,
			narration				,
			multi_shift				,
			notes						
from		min.df_asset_addcost_xf	
;

commit ;



//Asset Location 

truncate table	min.df_asset_loc	;

insert into		min.df_asset_loc
(	
			asset_loc_ix			,
			asset_ix					,
			slno						,
			xfer_dt					,
			location_ix				,
			narration				,
			notes										
)
select	asset_loc_ix			,
			asset_ix					,
			slno						,
			xfer_dt					,
			location_ix				,
			narration				,
			notes										
from		min.df_asset_loc_xf		
;

commit	;



//Asset Depreciation Gen. (C.A.) 

truncate table	min.tr_asset_depr	;

insert into		min.tr_asset_depr
(	
			min_mid					,
			min_stat					,
			depr_ix					,
			co_ix						,
			acyear_ix				,
			asset_gr_ix				,
			asset_gr_type			,
			ref_no					,
			ref_dt					,
			day_nos					,				
			tot_depr_amt			,
			narration				,
			notes						
)
select	min_mid,
			min_stat					,
			depr_ix					,
			co_ix						,
			acyear_ix				,
			asset_gr_ix				,
			asset_gr_type			,
			ref_no					,
			ref_dt					,
			day_nos					,				
			tot_depr_amt			,
			narration				,
			notes						
from		min.tr_asset_depr_xf	
;

commit	;


truncate table	min.tr_asset_depr_detl	;

insert into		min.tr_asset_depr_detl
(	
			depr_detl_ix			,
			depr_ix					,
			slno						,
			co_ix		  			 	,
			acyear_ix   			,
			asset_gr_ix 		  	,
			asset_ix					,
			addcost_ix				,
			disposal_ix				,
			location_ix				,
			cost_ix			   	,
			depr_method				,
			depr_basis				,
			day_nos					,
			last_gen_dt				,
			gen_dt					,
			op_wdv_amt				,  
			depr_ba					,
			depr_rt					,
			depr_amt					,
			clo_wdv_amt				,  
			revalue_yn				,	
			depr_fully_yn			,	
			row_type					,													
			narration				,
			notes						
)
select	depr_detl_ix			,
			depr_ix					,
			slno						,
			co_ix		  			 	,
			acyear_ix   			,
			asset_gr_ix 		  	,
			asset_ix					,
			addcost_ix				,
			disposal_ix				,
			location_ix				,
			cost_ix			   	,
			depr_method				,
			depr_basis				,
			day_nos					,
			last_gen_dt				,
			gen_dt					,
			op_wdv_amt				,  
			depr_ba					,
			depr_rt					,
			depr_amt					,
			clo_wdv_amt				,  
			revalue_yn				,	
			depr_fully_yn			,	
			row_type					,													
			narration				,
			notes						
from		min.tr_asset_depr_detl_xf	
;

commit	;


////--------------------------------------------------------



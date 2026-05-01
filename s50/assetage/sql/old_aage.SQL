// //	SQL For data xfer from OLD -->> NEW AssetAge	// //	
//----------------------------------------------------//




drop table	min.df_location_xf	;	

create table	min.df_location_xf
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 				,
	min_stat					varchar(50)					,
	location_ix				numeric(18,0)	not null	,
	location_cd				varchar(20) 				,
	location_title			varchar(100)				,
	notes						varchar(500)				,
	location_site			varchar(50)					
);

grant all on min.df_location_xf to min_user ;
 


drop table	min.df_asset_gr_xf	;	
 
create table	min.df_asset_gr_xf
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 				,
	min_stat					varchar(50)					,
	asset_gr_ix				numeric(18,0)	not null	,
	asset_gr_cd				varchar(20)					,
	asset_gr_title			varchar(100)				,
	asset_gr_type			varchar(3)					,
	asset_gr_categ			varchar(50)					,
	depr_method				varchar(3)					,
	depr_rt					numeric(6,2)				,
	notes						varchar(500)				,
	depr_basis			varchar(3)												,
	resi_value_rt		numeric(6,2)											,
	est_life		 		numeric(6,0)											,
	multi_shift			varchar(3)											
);

grant all on min.df_asset_gr_xf to min_user ;
 


drop table	min.df_asset_xf	;	
 
create table	min.df_asset_xf
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 				,
	min_stat					varchar(50)					,
	asset_ix					numeric(18,0)	not null	,
	asset_cd					varchar(20)					,
	asset_title				varchar(100)				,
	co_ix						numeric(18,0)				,
	acyear_ix				numeric(18,0)				,
	asset_gr_ix				numeric(18,0)				,
	location_ix				numeric(18,0)				,
	inv_no					varchar(20)					,
	inv_dt					date							,
	manufacturer			varchar(50)					,
	supplier					varchar(50)					,
	purch_dt					date							,
	instal_dt				date							,
	curr_ins_policy_no	varchar(50)					,
	prev_ins_policy_no	varchar(50)					,
	guarentee				varchar(50)					,
	drive						varchar(50)					,
	hp							varchar(50)					,
	is_new					varchar(3)					,
	inv_amt					numeric(12,2)				,
	freight_amt				numeric(12,2)				,
	insurance_amt			numeric(12,2)				,
	st_amt					numeric(12,2)				,
	oct_amt					numeric(12,2)				,
	excise_amt				numeric(12,2)				,
	custom_amt				numeric(12,2)				,
	instal_amt				numeric(12,2)				,
	oth_amt					numeric(12,2)				,
	total_amt				numeric(12,2)				,
	sale_dt					date							,
	sale_amt					numeric(12,2)				,
	disposal_reason		varchar(500)				,
	in_stock					varchar(10)					,
	notes						varchar(500)				,
	it_asset_gr_ix			numeric(18,0)				,
	curr_location_ix		numeric(18,0)				,
	ca_asset_gr_ix  	numeric(18,0)											,
	org_location_ix 	numeric(18,0)											,
	asset_ty				varchar(3)												,
	tot_amt  			numeric(12,2)											,
	cost_ix  			numeric(18,0)											,
	narr					varchar(500) 											
 );

grant all on min.df_asset_xf to min_user ;
 

 
drop table	min.df_asset_addcost_xf	;	

create table	min.df_asset_addcost_xf	
(	
	addcost_ix				numeric(18,0)	not null	,
	asset_ix					numeric(18,0)				,
	slno						numeric(5,0)				,
	ref_no					varchar(50)					,
	ref_dt					date							,
	add_amt					numeric(12,2)				,
	narration				varchar(200)				,
	notes						varchar(500)				,
	revalue_yn				varchar(3)					,
	depr_method			varchar(3)												,
	depr_rt		 		numeric(6,2)											,
	depr_amt				numeric(12,2)											,
	depr_basis			varchar(3)												,
	exp_dt				date														,
	depr_fully_yn		varchar(3)												,	
	resi_value_rt		numeric(6,2)											,
	resi_value_amt		numeric(12,2)											,
	multi_shift			varchar(3)												
);

grant all on min.df_asset_addcost_xf to min_user ;

 
 
drop table	min.df_asset_loc_xf	;	

create table	min.df_asset_loc_xf
(	
	asset_loc_ix			numeric(18,0)	not null	,
	asset_ix					numeric(18,0)				,
	slno						numeric(5,0)				,
	xfer_dt					date							,
	location_ix				numeric(18,0)				,
	narration				varchar(200)				,
	notes						varchar(500)				
);

grant all on min.df_asset_loc_xf to min_user ;


 
drop table	min.tr_asset_depr_xf	;	

create table	min.tr_asset_depr_xf
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 				,
	min_stat					varchar(50)					,
	depr_ix					numeric(18,0)	not null	,
	co_ix						numeric(18,0)				,
	acyear_ix				numeric(18,0)				,
	asset_gr_ix				numeric(18,0)				,
	ref_no					varchar(50)					,
	ref_dt					date							,
	tot_depr_amt			numeric(12,2)				,
	asset_gr_type			varchar(3)					,
	narration				varchar(2000)				,
	notes						varchar(500)				,
	day_nos						numeric(12,2)											,
);

grant all on min.tr_asset_depr_xf to min_user ;
 


 
drop table	min.tr_asset_depr_detl_xf	;	

create table	min.tr_asset_depr_detl_xf
(	
	depr_detl_ix			numeric(18,0)	not null	,
	depr_ix					numeric(18,0)				,
	slno						numeric(5,0)				,
	asset_ix					numeric(18,0)				,
	location_ix				numeric(18,0)				,
	last_gen_dt				date							,
	gen_dt					date							,
	op_value					numeric(12,2)				,
	depr_rt					numeric(12,2)				,
	depr_amt					numeric(12,2)				,
	clos_value				numeric(12,2)				,
	narration				varchar(200)				,
	notes						varchar(500)				,
	co_ix		  			 		numeric(18,0)											,
	acyear_ix   				numeric(18,0)											,
	asset_gr_ix 		  		numeric(18,0)											,
 	addcost_ix					numeric(18,0)											,
 	disposal_ix					numeric(18,0)											,
	cost_ix			   		numeric(18,0)											,
	depr_method					varchar(3)												,
	depr_basis					varchar(3)												,
	day_nos						numeric(12,2)											,
	op_wdv_amt					numeric(12,2)											,  
	depr_ba						numeric(12,2)											,
	clo_wdv_amt					numeric(12,2)											,  
	revalue_yn					varchar(3)												,	
	depr_fully_yn				varchar(3)												,	
	row_type						varchar(3)													
);

grant all on min.tr_asset_depr_detl_xf to min_user ;


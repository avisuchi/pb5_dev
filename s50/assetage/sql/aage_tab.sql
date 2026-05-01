// //  SQL's For AssetAge : Software for Fixed Assets  // //

//	//	Latest Updation On : 01st July 2003



//Charateristics Info.

drop table	min.df_char	;

create table min.df_char
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	char_ix   			numeric(18,0)	not null								,
	char_cd   			varchar(20) 											,
	char_title			varchar(100)											,
	slno	   			numeric(5,0)											,
	notes					varchar(500) 											,
	primary key ( char_ix )
);

grant all on min.df_char to min_user ;

create unique index char_cd 
	on min.df_char (char_cd asc)	;

create unique index char_title 
	on min.df_char (char_title asc)	;



//Document Info.

drop table	min.df_doc	;

create table min.df_doc
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	doc_ix   			numeric(18,0)	not null								,
	doc_cd   			varchar(20) 											,
	doc_title			varchar(100)											,
	notes					varchar(500) 											,
	primary key ( doc_ix )
);

grant all on min.df_doc to min_user ;

create unique index doc_cd 
	on min.df_doc (doc_cd asc)	;

create unique index doc_title 
	on min.df_doc (doc_title asc)	;



//Location Info.

drop table	min.df_location	;

create table min.df_location
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	location_ix   		numeric(18,0)	not null								,
	location_cd   		varchar(20) 											,
	location_title		varchar(100)											,
	location_site		varchar(50)												,	
	notes					varchar(500) 											,
	primary key ( location_ix )
);

grant all on min.df_location to min_user ;

create unique index loc_cd 
	on min.df_location (location_cd asc)	;

create unique index loc_title 
	on min.df_location (location_title asc)	;



//Cost Center Info.

drop table	min.df_cost	;

create table min.df_cost
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cost_ix   			numeric(18,0)	not null								,
	cost_cd   			varchar(20) 											,
	cost_title			varchar(100)											,
	cost_categ			varchar(50)												,	
	notes					varchar(500) 											,
	primary key ( cost_ix )
);

grant all on min.df_cost to min_user ;

create unique index cost_cd 
	on min.df_cost (cost_cd asc)	;

create unique index cost_title 
	on min.df_cost (cost_title asc)	;



//Fixed Asset Group Info.

drop table	min.df_asset_gr	;

create table min.df_asset_gr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	asset_gr_ix   		numeric(18,0)	not null								,
	asset_gr_cd   		varchar(20) 											,
	asset_gr_title		varchar(100)											,
	asset_gr_type		varchar(3)												,
	asset_gr_categ		varchar(50)												,
	depr_method			varchar(3)												,
	depr_rt		 		numeric(6,2)											,
	depr_basis			varchar(3)												,
	resi_value_rt		numeric(6,2)											,
	est_life		 		numeric(6,0)											,
	multi_shift			varchar(3)												,
	notes					varchar(500) 											,
	primary key ( asset_gr_ix )
);

grant all on min.df_asset_gr to min_user ;

create unique index asg_cd 
	on min.df_asset_gr (asset_gr_cd asc)	;

create unique index asg_title 
	on min.df_asset_gr (asset_gr_title asc)	;



//Fixed Asset Info.

drop table	min.df_asset	;

create table min.df_asset
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	asset_ix	   		numeric(18,0)	not null								,
	asset_cd	   		varchar(20) 											,
	asset_title			varchar(100)											,
	co_ix		   		numeric(18,0)											,
	acyear_ix   		numeric(18,0)											,
	ca_asset_gr_ix  	numeric(18,0)											,
	it_asset_gr_ix		numeric(18,0)											,	
	org_location_ix 	numeric(18,0)											,
	inv_no	   		varchar(20) 											,
	inv_dt	   		date			 											,
	purch_dt				date														,
	instal_dt			date														,
	manufacturer    	varchar(100)											,
	supplier				varchar(100)											,
	guarentee			varchar(100)											,
	is_new				varchar(3)												,
	asset_ty				varchar(3)												,
	tot_amt  			numeric(12,2)											,
	cost_ix  			numeric(18,0)											,
	narr					varchar(500) 											,
	notes					varchar(500) 											,
	primary key ( asset_ix )													,	
	foreign key ast_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key ast_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)				,	
	foreign key ast_ca_asg_ix (ca_asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)	,	
	foreign key ast_it_asg_ix (it_asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)	,	
	foreign key ast_loc_ix (org_location_ix)	references min.df_location (location_ix)		,	
	foreign key ast_cost_ix (cost_ix)	references min.df_cost (cost_ix)								
);

grant all on min.df_asset to min_user ;

create unique index ast_cd 
	on min.df_asset (asset_cd asc)	;


drop table	min.df_asset_addcost	;

create table min.df_asset_addcost
(
 	addcost_ix			numeric(18,0)	not null								,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	add_amt				numeric(12,2)											,
	depr_method			varchar(3)												,
	depr_rt		 		numeric(6,2)											,
	depr_amt				numeric(12,2)											,
	depr_basis			varchar(3)												,
	exp_dt				date														,
	depr_fully_yn		varchar(3)												,	
	revalue_yn			varchar(3)												,	
	resi_value_rt		numeric(6,2)											,
	resi_value_amt		numeric(12,2)											,
	narration			varchar(200)											,
	multi_shift			varchar(3)												,
	notes					varchar(500)											,
	primary key ( addcost_ix )													,
	foreign key astac_asset_ix (asset_ix)	references min.df_asset (asset_ix)	
);

grant all on min.df_asset_addcost to min_user ;


drop table	min.df_asset_addcost_detl	;

create table min.df_asset_addcost_detl
(
 	addcost_detl_ix	numeric(18,0)	not null								,
 	addcost_ix			numeric(18,0)											,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	add_amt				numeric(12,2)											,
	supplier				varchar(100)											,
	narration			varchar(200)											,
	notes					varchar(500)											,
	primary key ( addcost_detl_ix )											,
	foreign key astac_asset_ix (asset_ix)	references min.df_asset (asset_ix)		,	
	foreign key astac_addcost_ix (addcost_ix)	references min.df_asset_addcost (addcost_ix)	
);

grant all on min.df_asset_addcost_detl to min_user ;


drop table	min.df_asset_disposal	;

create table min.df_asset_disposal
(
 	disposal_ix			numeric(18,0)	not null								,
 	addcost_ix			numeric(18,0)											,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	cost_of_sale		numeric(12,2)											,
	dep_upto_dt			numeric(12,2)											,
	disposal_amt		numeric(12,2)											,
	narration			varchar(200)											,
	notes					varchar(500)											,
	primary key ( disposal_ix )												,
	foreign key astds_asset_ix (asset_ix)	references min.df_asset (asset_ix)		,		
	foreign key astds_addcost_ix (addcost_ix)	references min.df_asset_addcost (addcost_ix)	
);

grant all on min.df_asset_disposal to min_user ;


drop table	min.df_asset_loc	;

create table min.df_asset_loc
(
 	asset_loc_ix		numeric(18,0)	not null								,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	xfer_dt				date														,
	location_ix   		numeric(18,0)											,
	narration			varchar(200)											,
	notes					varchar(500)											,
	primary key ( asset_loc_ix )												,
	foreign key astl_asset_ix (asset_ix)	references min.df_asset (asset_ix)	,	
	foreign key astl_location_ix (location_ix)	references min.df_location (location_ix)	
);

grant all on min.df_asset_loc to min_user ;


drop table	min.df_asset_doc	;

create table min.df_asset_doc
(
 	asset_doc_ix		numeric(18,0)	not null								,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	entry_dt				date														,
	doc_ix   			numeric(18,0)											,
	amt	   			numeric(12,2)											,
	due_dt				date														,
	action_taken_dt	date														,
	narration			varchar(200)											,
	notes					varchar(500)											,
	primary key ( asset_doc_ix )												,
	foreign key astd_doc_ix (doc_ix)	references min.df_doc (doc_ix) 		,	
	foreign key astd_asset_ix (asset_ix)	references min.df_asset (asset_ix)		
);

grant all on min.df_asset_doc to min_user ;


drop table	min.df_asset_char	;

create table min.df_asset_char
(
 	asset_char_ix		numeric(18,0)	not null								,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	char_title 			varchar(50)												,
	char_desc 			varchar(100)											,
	narration			varchar(200)											,
	notes					varchar(500)											,
	primary key ( asset_char_ix )												,
	foreign key astc_asset_ix (asset_ix)	references min.df_asset (asset_ix)		
);

grant all on min.df_asset_char to min_user ;



//Fixed Asset Depreciation Details

drop table	min.tr_asset_depr	;

create table min.tr_asset_depr
(
 	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	depr_ix		 			 	numeric(18,0)	not null								,
	co_ix		   				numeric(18,0)											,
	acyear_ix		   		numeric(18,0)											,
	asset_gr_ix   				numeric(18,0)											,
	asset_gr_type				varchar(3)												,
	ref_no						varchar(50)												,
	ref_dt						date														,
	day_nos						numeric(12,2)											,
	tot_depr_amt				numeric(12,2)											,
	narration					varchar(2000)											,
	notes							varchar(500) 											,
	primary key ( depr_ix )																,	
	foreign key dh_co_ix (co_ix)	references min.df_co (co_ix)				,		
	foreign key dh_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
	foreign key dh_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)		
);

grant all on min.tr_asset_depr to min_user ;


drop table	min.tr_asset_depr_detl	;

create table min.tr_asset_depr_detl
(
 	depr_detl_ix				numeric(18,0)	not null								,
 	depr_ix						numeric(18,0)											,
 	slno							numeric(5,0)											,
	co_ix		  			 		numeric(18,0)											,
	acyear_ix   				numeric(18,0)											,
	asset_gr_ix 		  		numeric(18,0)											,
 	asset_ix						numeric(18,0)											,
 	addcost_ix					numeric(18,0)											,
 	disposal_ix					numeric(18,0)											,
	location_ix		   		numeric(18,0)											,
	cost_ix			   		numeric(18,0)											,
	depr_method					varchar(3)												,
	depr_basis					varchar(3)												,
	day_nos						numeric(12,2)											,
	last_gen_dt					date														,
	gen_dt						date														,
	op_wdv_amt					numeric(12,2)											,  
	depr_ba						numeric(12,2)											,
	depr_rt						numeric(12,2)											,
	depr_amt						numeric(12,2)											,
	clo_wdv_amt					numeric(12,2)											,  
	revalue_yn					varchar(3)												,	
	depr_fully_yn				varchar(3)												,	
	row_type						varchar(3)												,	
	narration					varchar(200)											,	
	notes							varchar(500)											,
	n_day_nos					numeric(12,2)											,
	n_depr_amt					numeric(12,2)											,
	e_day_nos					numeric(12,2)											,
	e_depr_amt					numeric(12,2)											,
	primary key ( depr_detl_ix )														,	
	foreign key dd_depr_ix (depr_ix)	references min.tr_asset_depr (depr_ix)							,
	foreign key dd_co_ix (co_ix)	references min.df_co (co_ix)											,			
	foreign key dd_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)					,			
	foreign key dd_asset_ix (asset_ix)	references min.df_asset (asset_ix)							,			
	foreign key dd_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)			,			
	foreign key dd_addcost_ix (addcost_ix)	references min.df_asset_addcost (addcost_ix)			,
	foreign key dd_disposal_ix (disposal_ix)	references min.df_asset_disposal (disposal_ix)	,
	foreign key dd_location_ix (location_ix)	references min.df_location (location_ix)			,	
	foreign key dd_cost_ix (cost_ix)	references min.df_cost (cost_ix)									
);

grant all on min.tr_asset_depr_detl to min_user ;



//Extra No. Of Days Details

drop table	min.tr_extra_daynos	;

create table min.tr_extra_daynos
(
 	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	daynos_ix				 	numeric(18,0)	not null								,
	co_ix		   				numeric(18,0)											,
	acyear_ix		   		numeric(18,0)											,
	location_ix   				numeric(18,0)											,
	ref_no						varchar(50)												,
	ref_dt						date														,
	day_nos						numeric(12,2)											,
	narration					varchar(2000)											,
	notes							varchar(500) 											,
	primary key ( daynos_ix )															,	
	foreign key dnh_co_ix (co_ix)	references min.df_co (co_ix)				,		
	foreign key dnh_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
	foreign key dnh_location_ix (location_ix)	references min.df_location (location_ix)		
);

grant all on min.tr_extra_daynos to min_user ;


drop table	min.tr_extra_daynos_detl	;

create table min.tr_extra_daynos_detl
(
 	daynos_detl_ix				numeric(18,0)	not null								,
 	daynos_ix					numeric(18,0)											,
 	slno							numeric(5,0)											,
	co_ix		  			 		numeric(18,0)											,
	acyear_ix   				numeric(18,0)											,
	location_ix		   		numeric(18,0)											,
	asset_gr_ix 		  		numeric(18,0)											,
	day_nos						numeric(12,2)											,
	narration					varchar(200)											,	
	notes							varchar(500)											,
	primary key ( daynos_detl_ix )													,	
	foreign key dnd_daynos_ix (daynos_ix)	references min.tr_extra_daynos (daynos_ix)			,
	foreign key dnd_co_ix (co_ix)	references min.df_co (co_ix)											,			
	foreign key dnd_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)					,			
	foreign key dnd_location_ix (location_ix)	references min.df_location (location_ix)			,	
	foreign key dnd_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)						
);

grant all on min.tr_extra_daynos_detl to min_user ;








////////-----------------------------------------------------------------------------
//
////Fixed Asset Depreciation Details ( For I.Tax Purpose )
//
//drop table	min.tr_asset_it_depr	;
//
//create table min.tr_asset_it_depr
//(
// 	min_uid				varchar(50)		not null	default current user	,
//	min_mid				varchar(50)												,
//	min_stat				varchar(50)												,
//	it_depr_ix 		 	numeric(18,0)	not null								,
//	co_ix		   		numeric(18,0)											,
//	acyear_ix   		numeric(18,0)											,
//	asset_gr_ix   		numeric(18,0)											,
//	ref_no				varchar(50)												,
//	ref_dt				date														,
//	tot_depr_amt		numeric(12,2)											,
//	asset_gr_type		varchar(3)												,
//	narration			varchar(2000)											,
//	notes					varchar(500) 											,
//	primary key ( it_depr_ix )														,	
//	foreign key dh_co_ix (co_ix)	references min.df_co (co_ix)		,		
//	foreign key dh_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
//	foreign key dh_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)		
//);
//
//grant all on min.tr_asset_it_depr to min_user ;
//
//
//drop table	min.tr_asset_it_depr_detl	;
//
//create table min.tr_asset_it_depr_detl
//(
// 	it_depr_detl_ix			numeric(18,0)	not null						,
// 	it_depr_ix					numeric(18,0)									,
// 	slno							numeric(5,0)									,
//	row_ty						numeric(5,0)									,
//	row_desc						varchar(100)									,
//	row_fr_date					date												,	
//	row_to_date					date												,	
//	hp								varchar(50)										,
//	last_gen_dt					date												,
//	gen_dt						date												,
//	depr_rt						numeric(12,2)									,
//	op_value						numeric(12,2)									,  
//	op_ast_no					numeric(5,0)									,  
//	add_value					numeric(12,2)									,  
//	add_ast_no					numeric(5,0)									,  
//	sale_value					numeric(12,2)									,  
//	sale_ast_no					numeric(5,0)									,  
//	tot_value					numeric(12,2)									,  
//	tot_ast_no					numeric(5,0)									,  
//	depr_amt						numeric(12,2)									,
//	profit_loss					numeric(12,2)									,
//	clos_value					numeric(12,2)									,
//	clos_ast_no					numeric(5,0)									,  
//	narration					varchar(200)									,	
//	notes							varchar(500)									,
//	asset_gr_ix   				numeric(18,0)									,
//	primary key ( it_depr_detl_ix )											,	
//	foreign key dd_it_depr_ix (it_depr_ix)	references min.tr_asset_it_depr (it_depr_ix)	,
//);
//
//grant all on min.tr_asset_it_depr_detl to min_user ;
//
//
//drop table	min.tr_asset_it_depr_trn	;
//
//create table min.tr_asset_it_depr_trn
//(
// 	it_depr_trn_ix				numeric(18,0)	not null						,
// 	it_depr_detl_ix			numeric(18,0)									,
// 	it_depr_ix					numeric(18,0)									,
//	asset_gr_ix   				numeric(18,0)									,
//	asset_ix 	  				numeric(18,0)									,
//	trn_ty						varchar(1)										,
// 	slno							numeric(5,0)									,
//	hp								varchar(50)										,
//	row_ty						numeric(5,0)									,
//	trn_value					numeric(12,2)									,  
//	trn_dt						date												,  
//	primary key ( it_depr_trn_ix )											,	
//);
//
//grant all on min.tr_asset_it_depr_trn to min_user ;


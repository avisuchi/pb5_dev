//	//	18th Sep 2002


drop table min.tmp_trial	;

create table min.tmp_trial
(	session_id			numeric(18,0),
	row_type				integer,
	row_type_1			integer,
	ac_ix					numeric(18,0),
	acsl_gr_ix			numeric(18,0),
	ac_categ_ix			numeric(18,0),
	acgroup_ix			numeric(18,0),
	pb_cd					varchar(50),
	fa_year				integer,
	fa_month				integer,
	fa_amt				numeric(18,2),
	fa_amt_1				numeric(18,2),
	fa_amt_2				numeric(18,2)
)	;

grant all on min.tmp_trial to min_user	;


drop view min.vdf_acgroup_all_level ;

create view min.vdf_acgroup_all_level
as	
select 	
		5 as level_no,
		gr.acgroup_ix as acgroup_ix,
		level_0.print_pos as pos_0,
		level_0.acgroup_title as group_0,
		level_0.acgroup_ix as level0_ix,
		level_1.print_pos as pos_1,
		level_1.acgroup_title as group_1,
		level_1.acgroup_ix as level1_ix,
		level_2.print_pos as pos_2,
		level_2.acgroup_title as group_2,
		level_2.acgroup_ix as level2_ix,
		level_3.print_pos as pos_3,
		level_3.acgroup_title as group_3,
		level_3.acgroup_ix as level3_ix,
		level_4.print_pos as pos_4,
		level_4.acgroup_title as group_4,
		level_4.acgroup_ix as level4_ix,
		level_5.print_pos as pos_5,
		level_5.acgroup_title as group_5,
		level_5.acgroup_ix as level5_ix,
		null as pos_6,
		null as group_6,
		null as level6_ix
from
		min.df_acgroup_exp  gr,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3,
		min.df_acgroup_exp  level_4,
		min.df_acgroup_exp  level_5
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix
		and gr.level4_ix = level_4.acgroup_ix
		and gr.level5_ix = level_5.acgroup_ix

union all

select 
		4 ,	
		gr.acgroup_ix,
		level_0.print_pos,
		level_0.acgroup_title,
		level_0.acgroup_ix,
		null,
		null,
		null,
		level_1.print_pos,
		level_1.acgroup_title,
		level_1.acgroup_ix,
		level_2.print_pos,
		level_2.acgroup_title,
		level_2.acgroup_ix,
		level_3.print_pos,
		level_3.acgroup_title,
		level_3.acgroup_ix,
		level_4.print_pos,
		level_4.acgroup_title,
		level_4.acgroup_ix,
		level_5.print_pos,
		level_5.acgroup_title,
		level_5.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_5 on gr.level5_ix = level_5.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3,
		min.df_acgroup_exp  level_4
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix
		and gr.level4_ix = level_4.acgroup_ix

union all

select 
		3 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix ,
		level_2.print_pos ,
		level_2.acgroup_title ,
		level_2.acgroup_ix ,
		level_3.print_pos ,
		level_3.acgroup_title ,
		level_3.acgroup_ix,
		level_4.print_pos,
		level_4.acgroup_title,
		level_4.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_4 on gr.level4_ix = level_4.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix

union all

select 
		2 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix ,
		level_2.print_pos ,
		level_2.acgroup_title ,
		level_2.acgroup_ix, 
		level_3.print_pos,
		level_3.acgroup_title,
		level_3.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_3 on gr.level3_ix = level_3.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix

union all

select 
		1 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix, 
		level_2.print_pos,
		level_2.acgroup_title,
		level_2.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_2 on gr.level2_ix = level_2.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix

union all

select 
		0 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos,
		level_1.acgroup_title,
		level_1.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_1 on gr.level1_ix = level_1.acgroup_ix,
		min.df_acgroup_exp  level_0
where
		gr.root_acgroup_ix = level_0.acgroup_ix
;
		
grant all on min.vdf_acgroup_all_level to min_user;


//////
//////======================================================
//////


// //  SQL's For MINASSET.PBL  // //

//	//	Latest Updation On : 28th Aug 2002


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
	notes					varchar(500) 											,
	primary key ( asset_gr_ix )
);

grant all on min.df_asset_gr to min_user ;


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
	asset_gr_ix   		numeric(18,0)											,
	location_ix   		numeric(18,0)											,
	inv_no	   		varchar(20) 											,
	inv_dt	   		date			 											,
	manufacturer    	varchar(50)												,
	supplier				varchar(50)												,
	purch_dt				date														,
	instal_dt			date														,
	curr_ins_policy_no	varchar(50)											,
	prev_ins_policy_no	varchar(50)											,
	guarentee			varchar(50)												,
	drive					varchar(50)												,
	hp						varchar(50)												,
	is_new				varchar(3)												,
	inv_amt				numeric(12,2)											,
	freight_amt			numeric(12,2)											, 
	insurance_amt  	numeric(12,2)											, 
	st_amt				numeric(12,2)											,
	oct_amt				numeric(12,2)											,
	excise_amt  		numeric(12,2)											,
	custom_amt  		numeric(12,2)											,
	instal_amt			numeric(12,2)											, 
	oth_amt 				numeric(12,2)											, 
	total_amt			numeric(12,2)											, 
	sale_dt				date														,
	sale_amt				numeric(12,2)											,
	disposal_reason	varchar(500)											,
	in_stock				varchar(10)												,
	notes					varchar(500) 											,
	it_asset_gr_ix		numeric(18,0)											,	
	curr_location_ix	numeric(18,0)											,				
	primary key ( asset_ix )													,	
	foreign key ast_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key ast_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
	foreign key ast_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)	,	
	foreign key ast_location_ix (location_ix)	references min.df_location (location_ix)				
);

grant all on min.df_asset to min_user ;


drop table	min.df_asset_addcost	;

create table min.df_asset_addcost
(
 	addcost_ix			numeric(18,0)	not null								,
 	asset_ix				numeric(18,0)											,
 	slno					numeric(5,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	add_amt				numeric(12,2)											,
	narration			varchar(200)											,
	notes					varchar(500)											,
	revalue_yn			varchar(3)												,	
	primary key ( addcost_ix )													,
	foreign key astac_asset_ix (asset_ix)	references min.df_asset (asset_ix)	
);

grant all on min.df_asset_addcost to min_user ;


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
	foreign key astl_asset_ix (asset_ix)	references min.df_asset (asset_ix)	
);

grant all on min.df_asset_loc to min_user ;


//Fixed Asset Depreciation Details

drop table	min.tr_asset_depr	;

create table min.tr_asset_depr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	depr_ix 			 	numeric(18,0)	not null								,
	co_ix		   		numeric(18,0)											,
	acyear_ix   		numeric(18,0)											,
	asset_gr_ix   		numeric(18,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	tot_depr_amt		numeric(12,2)											,
	asset_gr_type		varchar(3)												,
	narration			varchar(2000)											,
	notes					varchar(500) 											,
	primary key ( depr_ix )														,	
	foreign key dh_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key dh_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
	foreign key dh_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)		
);

grant all on min.tr_asset_depr to min_user ;


drop table	min.tr_asset_depr_detl	;

create table min.tr_asset_depr_detl
(
 	depr_detl_ix				numeric(18,0)	not null						,
 	depr_ix						numeric(18,0)									,
 	slno							numeric(5,0)									,
 	asset_ix						numeric(18,0)									,
	location_ix		   		numeric(18,0)									,
	last_gen_dt					date												,
	gen_dt						date												,
	op_value						numeric(12,2)									,  
	depr_rt						numeric(12,2)									,
	depr_amt						numeric(12,2)									,
	clos_value					numeric(12,2)									,
	narration					varchar(200)									,	
	notes							varchar(500)									,
	primary key ( depr_detl_ix )												,	
	foreign key dd_depr_ix (depr_ix)	references min.tr_asset_depr (depr_ix)	,
	foreign key dd_asset_ix (asset_ix)	references min.df_asset (asset_ix)	,			
	foreign key dd_location_ix (location_ix)	references min.df_location (location_ix)	
);

grant all on min.tr_asset_depr_detl to min_user ;



//Fixed Asset Depreciation Details ( For I.T. Purpose )

drop table	min.tr_asset_it_depr	;

create table min.tr_asset_it_depr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	it_depr_ix 		 	numeric(18,0)	not null								,
	co_ix		   		numeric(18,0)											,
	acyear_ix   		numeric(18,0)											,
	asset_gr_ix   		numeric(18,0)											,
	ref_no				varchar(50)												,
	ref_dt				date														,
	tot_depr_amt		numeric(12,2)											,
	asset_gr_type		varchar(3)												,
	narration			varchar(2000)											,
	notes					varchar(500) 											,
	primary key ( it_depr_ix )														,	
	foreign key dh_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key dh_acyear_ix (acyear_ix)	references min.df_acyear (acyear_ix)			,	
	foreign key dh_asset_gr_ix (asset_gr_ix)	references min.df_asset_gr (asset_gr_ix)		
);

grant all on min.tr_asset_it_depr to min_user ;


drop table	min.tr_asset_it_depr_detl	;

create table min.tr_asset_it_depr_detl
(
 	it_depr_detl_ix			numeric(18,0)	not null						,
 	it_depr_ix					numeric(18,0)									,
 	slno							numeric(5,0)									,
	row_ty						numeric(5,0)									,
	row_desc						varchar(100)									,
	row_fr_date					date												,	
	row_to_date					date												,	
	hp								varchar(50)										,
	last_gen_dt					date												,
	gen_dt						date												,
	depr_rt						numeric(12,2)									,
	op_value						numeric(12,2)									,  
	op_ast_no					numeric(5,0)									,  
	add_value					numeric(12,2)									,  
	add_ast_no					numeric(5,0)									,  
	sale_value					numeric(12,2)									,  
	sale_ast_no					numeric(5,0)									,  
	tot_value					numeric(12,2)									,  
	tot_ast_no					numeric(5,0)									,  
	depr_amt						numeric(12,2)									,
	profit_loss					numeric(12,2)									,
	clos_value					numeric(12,2)									,
	clos_ast_no					numeric(5,0)									,  
	narration					varchar(200)									,	
	notes							varchar(500)									,
	asset_gr_ix   				numeric(18,0)									,
	primary key ( it_depr_detl_ix )											,	
	foreign key dd_it_depr_ix (it_depr_ix)	references min.tr_asset_it_depr (it_depr_ix)	,
);

grant all on min.tr_asset_it_depr_detl to min_user ;


drop table	min.tr_asset_it_depr_trn	;

create table min.tr_asset_it_depr_trn
(
 	it_depr_trn_ix				numeric(18,0)	not null						,
 	it_depr_detl_ix			numeric(18,0)									,
 	it_depr_ix					numeric(18,0)									,
	asset_gr_ix   				numeric(18,0)									,
	asset_ix 	  				numeric(18,0)									,
	trn_ty						varchar(1)										,
 	slno							numeric(5,0)									,
	hp								varchar(50)										,
	row_ty						numeric(5,0)									,
	trn_value					numeric(12,2)									,  
	trn_dt						date												,  
	primary key ( it_depr_trn_ix )											,	
);

grant all on min.tr_asset_it_depr_trn to min_user ;


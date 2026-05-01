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


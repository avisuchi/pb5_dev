// //  SQL's For Cargo : Software for Parcel Transportation  // //

//	//	Latest Updation On : 22th Sep 2003



//City Info.

drop table	min.df_city	;

create table min.df_city
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	city_ix   			numeric(18,0)	not null								,
	city_cd   			varchar(20) 											,
	city_title			varchar(100)											,
	city_ac_ix   		numeric(18,0)											,
	notes					varchar(500) 											,
	primary key ( city_ix )														,	
	foreign key ct_ac_fk (city_ac_ix)	references min.df_ac (ac_ix)					
);

grant all on min.df_city to min_user ;



//Vehicle Type Information

drop table	min.df_veh_ty	;

create table	min.df_veh_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ty_ix			numeric(18,0)	not null								,
	veh_ty_cd			varchar(20)												,
	veh_ty_title		varchar(100)											,  
	notes					varchar(500)											,
	primary key (veh_ty_ix)			
);

grant all on min.df_veh_ty to min_user		;	



//Vehicle Information

drop table	min.df_veh	;

create table	min.df_veh					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ix				numeric(18,0)	not null								,
	veh_cd				varchar(20)												,
	veh_title			varchar(100)											,  
	veh_ty_ix			numeric(18,0)											,
	hired_yn				varchar(1)												,
	veh_ac_ix			numeric(18,0)											,
	notes					varchar(500)											,
	primary key (veh_ix)															,
	foreign key vh_ac_fk (veh_ac_ix)	references min.df_ac (ac_ix)	,				
	foreign key vh_vehty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)					
);

grant all on min.df_veh to min_user		;	



//Income/Expenditure Information

drop table	min.df_inex	;

create table	min.df_inex					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inex_ix				numeric(18,0)	not null								,
	inex_cd				varchar(20)												,
	inex_title			varchar(100)											,
	inex_ty				varchar(1)												, 
	inc_exp				varchar(1)												, 
	notes					varchar(500)											,
	primary key (inex_ix)			
);

grant all on min.df_inex to min_user		;	



//Consignment Details

drop table	min.tr_cons	;

create table min.tr_cons
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cons_ix   			numeric(18,0)	not null								,
	cons_no   			varchar(20) 											,
	cons_dt   			date			 											,
	co_ix 				numeric(18,0)											,
	fr_city_ix			numeric(18,0)											,
	to_city_ix			numeric(18,0)											,
	party_ac_ix			numeric(18,0)											,
	consignor_name		varchar(100) 											,
	consignor_addr		varchar(200) 											,
	consignee_name		varchar(100) 											,
	consignee_addr		varchar(200) 											,
	pkg_method			varchar(100) 											,
	pkt_contain			varchar(500) 											,
	pkt_nos				numeric(5,0)											,
	tot_wgt				numeric(12,4)											,
	wgt_uom				varchar(50) 											,
	rate					numeric(12,2)											,
	tot_amt				numeric(12,2)											,
	paid_amt				numeric(12,2)											,
	to_pay_amt			numeric(12,2)											,	
	to_bill_amt			numeric(12,2)											,	
	narr					varchar(500) 											,
	notes					varchar(500) 											,
	fa_ix 				numeric(18,0)											,
	pb_ix 				numeric(18,0)											,
	cash_ac_ix 			numeric(18,0)											,
	paid_ac_ix 			numeric(18,0)											,
	to_pay_ac_ix 		numeric(18,0)											,
	city_ac_ix 			numeric(18,0)											,
	primary key ( cons_ix )														,	
	foreign key cn_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key cn_fr_city_fk (fr_city_ix)	references min.df_city (city_ix)		,			
	foreign key cn_to_city_fk (to_city_ix)	references min.df_city (city_ix)		,			
	foreign key cn_party_ac_fk (party_ac_ix)	references min.df_ac (ac_ix)		,			
	foreign key cn_pb_fk (pb_ix)	references min.df_pb (pb_ix)						,	
	foreign key cn_cash_ac_fk (cash_ac_ix)	references min.df_ac (ac_ix)			,	
	foreign key cn_paid_ac_fk (paid_ac_ix)	references min.df_ac (ac_ix)			,	
	foreign key cn_to_pay_ac_fk (to_pay_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key cn_city_ac_fk (city_ac_ix)	references min.df_ac (ac_ix)				
);

grant all on min.tr_cons to min_user ;



//Manifest Details

drop table	min.tr_manifest	;

create table min.tr_manifest
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	manifest_ix   		numeric(18,0)	not null								,
	manifest_no 		varchar(20) 											,
	manifest_dt 		date			 											,
	co_ix 				numeric(18,0)											,
	fr_city_ix			numeric(18,0)											,
	to_city_ix			numeric(18,0)											,
	veh_ix				numeric(18,0)											,
	unload_dt	 		date			 											,
	narr					varchar(500) 											,
	notes					varchar(500) 											,
	primary key ( manifest_ix )												,
	foreign key mfh_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key mfh_fr_city_fk (fr_city_ix)	references min.df_city (city_ix)		,			
	foreign key mfh_to_city_fk (to_city_ix)	references min.df_city (city_ix)		,			
	foreign key mfh_veh_fk (veh_ix)	references min.df_veh (veh_ix)							
);

grant all on min.tr_manifest to min_user ;


drop table	min.tr_manifest_detl	;

create table min.tr_manifest_detl
(
	manifest_detl_ix  numeric(18,0)	not null								,
	manifest_ix   		numeric(18,0)											,
	slno		   		numeric(5,0)											,
	cons_ix   			numeric(18,0)											,
	manifest_no 		varchar(20) 											,
	manifest_dt 		date			 											,
	co_ix 				numeric(18,0)											,
	fr_city_ix			numeric(18,0)											,
	to_city_ix			numeric(18,0)											,
	veh_ix				numeric(18,0)											,
	unload_dt	 		date			 											,
	cons_condition		varchar(200) 											,
	notes					varchar(500) 											,
	primary key ( manifest_detl_ix )											,
	foreign key mfd_master_fk (manifest_ix)	references min.tr_manifest (manifest_ix)	,			
	foreign key mfd_cons_fk (cons_ix)	references min.tr_cons (cons_ix)									
);

grant all on min.tr_manifest_detl to min_user ;



//Delivery Details

drop table	min.tr_dely	;

create table min.tr_dely
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	dely_ix   			numeric(18,0)	not null								,
	dely_dt   			date			 											,
	co_ix 				numeric(18,0)											,
	cons_ix   			numeric(18,0)											,
	to_pay_amt			numeric(12,2)											,	
	paid_on_dely		numeric(12,2)											,
	rebate_amt			numeric(12,2)											,
	claim_amt			numeric(12,2)											,
	rebate_reason		varchar(500) 											,
	claim_reason		varchar(500) 											,
	narr					varchar(500) 											,
	notes					varchar(500) 											,
	fa_ix 				numeric(18,0)											,
	pb_ix 				numeric(18,0)											,
	cash_ac_ix 			numeric(18,0)											,	
	rebate_ac_ix 		numeric(18,0)											,	
	claim_ac_ix 		numeric(18,0)											,	
	city_ac_ix 			numeric(18,0)											,
	manifest_detl_ix 	numeric(18,0)											,
	primary key ( dely_ix )														,
	foreign key dely_co_fk (co_ix)	references min.df_co (co_ix)	,			
	foreign key dely_cons_fk (cons_ix)	references min.tr_cons (cons_ix)			,
	foreign key dely_cash_ac_fk (cash_ac_ix)	references min.df_ac (ac_ix)		,
	foreign key dely_rebate_ac_fk (rebate_ac_ix)	references min.df_ac (ac_ix)	,
	foreign key dely_claim_ac_fk (claim_ac_ix)	references min.df_ac (ac_ix)	,
	foreign key dely_city_ac_fk (city_ac_ix)	references min.df_ac (ac_ix)		,		
	foreign key dely_md_fk (manifest_detl_ix)	references min.tr_manifest_detl (manifest_detl_ix)	
);

grant all on min.tr_dely to min_user ;


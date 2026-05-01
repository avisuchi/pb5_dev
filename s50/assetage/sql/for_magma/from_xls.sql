//	//	Data Received From EXCEL - For  M A G M A	//	//
//	//	-----------------------------------------	//	//
//	//	09 th October 2003							   //	//
//	//===========================================//	//



//////============================================================================

//////	Create Table For Receiving Data From Excel File Save As (*.txt)

drop table	min.xf_ast_dtl	;	

create table	min.xf_ast_dtl
(	
	slno						varchar(500) 				,
	aquisition_dt			varchar(500)				,
	pur_vch_no				varchar(500) 				,
	asset_desc				varchar(500) 				,
	loc_desc					varchar(500) 				,
	pur_from					varchar(500) 				,
	inv_no					varchar(500) 				,
	op_cost					varchar(500) 				,
	add_cost					varchar(500) 				,
	freight_amt				varchar(500) 				,
	other_amt				varchar(500) 				,
	tot_cost					varchar(500) 				,
	sale_dt					varchar(500)				,
	sale_to					varchar(500) 				,
	sale_amt					varchar(500) 				,
	dep_rt					varchar(500) 				,
	dep_op_amt				varchar(500) 				,
	dep_dur_prd				varchar(500) 				,
	dep_on_add				varchar(500) 				,
	dep_on_sale				varchar(500) 				,
	dep_clo_amt				varchar(500) 				,
	op_wdv					varchar(500) 				,
	clo_wdv					varchar(500) 				,
	asset_gr_desc			varchar(500) 				
);

grant all on min.xf_ast_dtl to min_user ;



//////============================================================================

//////	Importing Data From Excel File Save As (*.txt)



//////	Land & Building

load table min.xf_ast_dtl from 'c:\\pb5_dwa\\pa\\magma\\fa_reg_lb.txt'
	format 'ascii' delimited by '\x09' STRIP  ON  QUOTES ON ;

update	min.xf_ast_dtl	
set		asset_gr_desc = 'Land & Building'	
where		((asset_gr_desc = '') or (asset_gr_desc is null))	
;	

commit	;



//////	Computers

load table min.xf_ast_dtl from 'c:\\pb5_dwa\\pa\\magma\\fa_reg_cm.txt'
	format 'ascii' delimited by '\x09' STRIP  ON  QUOTES ON ;

update	min.xf_ast_dtl	
set		asset_gr_desc = 'computers'	
where		((asset_gr_desc = '') or (asset_gr_desc is null))	
;	

commit	;



//////	Furniture & Fixture

load table min.xf_ast_dtl from 'c:\\pb5_dwa\\pa\\magma\\fa_reg_ff.txt'
	format 'ascii' delimited by '\x09' STRIP  ON  QUOTES ON ;

update	min.xf_ast_dtl	
set		asset_gr_desc = 'Furniture & Fixture'	
where		((asset_gr_desc = '') or (asset_gr_desc is null))	
;	

commit	;



//////	Electrical Equipment & A.C.

load table min.xf_ast_dtl from 'c:\\pb5_dwa\\pa\\magma\\fa_reg_ee.txt'
	format 'ascii' delimited by '\x09' STRIP  ON  QUOTES ON ;

update	min.xf_ast_dtl	
set		asset_gr_desc = 'Electrical Equipment & A.C.'	
where		((asset_gr_desc = '') or (asset_gr_desc is null))	
;	

commit	;



//////	Vehicle

load table min.xf_ast_dtl from 'c:\\pb5_dwa\\pa\\magma\\fa_reg_vh.txt'
	format 'ascii' delimited by '\x09' STRIP  ON  QUOTES ON ;

update	min.xf_ast_dtl	
set		asset_gr_desc = 'Vehicle'	
where		((asset_gr_desc = '') or (asset_gr_desc is null))	
;	

commit	;



//////============================================================================

//////	Add Columns

alter table	min.xf_ast_dtl		
add	
(	
	aquisition_date		date							,
	op_cost_n				numeric(12,2) 				,
	add_cost_n				numeric(12,2) 				,
	freight_amt_n			numeric(12,2) 				,
	other_amt_n				numeric(12,2) 				,
	tot_cost_n				numeric(12,2) 				,
	sale_date				date							,
	sale_amt_n				numeric(12,2) 				,
	dep_rt_n					numeric(12,2) 				,
	dep_op_amt_n			numeric(12,2) 				,
	dep_dur_prd_n			numeric(12,2) 				,
	dep_on_add_n			numeric(12,2)				,
	dep_on_sale_n			numeric(12,2) 				,
	dep_clo_amt_n			numeric(12,2) 				,
	op_wdv_n					numeric(12,2)				,
	clo_wdv_n				numeric(12,2) 				
);		



//////============================================================================

//////	Update Columns

update	min.xf_ast_dtl		
set		op_cost_n = 0.00			,
			add_cost_n = 0.00			,
			freight_amt_n = 0.00		,
			other_amt_n = 0.00		,
			tot_cost_n = 0.00			,
			sale_amt_n = 0.00			,
			dep_rt_n = 0.00			,
			dep_op_amt_n = 0.00		,
			dep_dur_prd_n = 0.00		,
			dep_on_add_n = 0.00		,
			dep_on_sale_n = 0.00		,
			dep_clo_amt_n = 0.00		,
			op_wdv_n = 0.00			,
			clo_wdv_n = 0.00		 				

;	

commit	;	


update	min.xf_ast_dtl		
set		op_cost_n = op_cost	
where		op_cost_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		add_cost_n = add_cost	
where		add_cost_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		freight_amt_n = freight_amt	
where		freight_amt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		other_amt_n = other_amt	
where		other_amt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		tot_cost_n = tot_cost	
where		tot_cost_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		sale_amt_n = sale_amt	
where		sale_amt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_rt_n = dep_rt	
where		dep_rt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_op_amt_n = dep_op_amt	
where		dep_op_amt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_dur_prd_n = dep_dur_prd	
where		dep_dur_prd_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_on_add_n = dep_on_add	
where		dep_on_add_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_on_sale_n = dep_on_sale	
where		dep_on_sale_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		dep_clo_amt_n = dep_clo_amt	
where		dep_clo_amt_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		op_wdv_n = op_wdv	
where		op_wdv_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		clo_wdv_n = clo_wdv	
where		clo_wdv_n = 0.00	
;	

commit	;	


update	min.xf_ast_dtl		
set		aquisition_date = ymd( substring( aquisition_dt, 7, 2 ), substring( aquisition_dt, 4, 2 ), substring( aquisition_dt, 1, 2 ) )		
where		length( trim( aquisition_dt ) ) = 8	
;	

commit	;	


update	min.xf_ast_dtl		
set		aquisition_date = ymd( 2000, substring( aquisition_dt, 4, 2 ), substring( aquisition_dt, 1, 2 ) )		
where		length( trim( aquisition_dt ) ) = 8		
and		substring( aquisition_dt, 7, 2 ) = '00'	
;	

commit	;	


update	min.xf_ast_dtl		
set		aquisition_date = ymd( substring( aquisition_dt, 7, 4 ), substring( aquisition_dt, 4, 2 ), substring( aquisition_dt, 1, 2 ) )		
where		length( trim( aquisition_dt ) ) = 10	
;	

commit	;	



//////============================================================================

//////	Create Xfer Table AS Required By The Software



//////	Xfer Location

drop table	min.xf_df_location	;	

create table	min.xf_df_location
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 											,
	min_stat					varchar(50)												,
	location_ix				numeric(18,0)											,
	location_cd				varchar(20) 											,
	location_title			varchar(100)											,
	location_site			varchar(50)												,
	notes						varchar(500)				
);

grant all on min.xf_df_location to min_user ;
 


//////	Xfer Asset Group

drop table	min.xf_df_asset_gr	;	
 
create table	min.xf_df_asset_gr
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)								 				,
	min_stat					varchar(50)												,
	asset_gr_ix				numeric(18,0)											,
	asset_gr_cd				varchar(20)												,
	asset_gr_title			varchar(100)											,
	asset_gr_type			varchar(3)												,
	asset_gr_categ			varchar(50)												,
	depr_method				varchar(3)												,
	depr_rt					numeric(6,2)											,
	depr_basis				varchar(3)												,
	resi_value_rt			numeric(6,2)											,
	est_life		 			numeric(6,0)											,
	multi_shift				varchar(3)												,	
	notes						varchar(500)											
);

grant all on min.xf_df_asset_gr to min_user ;
 


//////	Xfer Asset

drop table	min.xf_df_asset	;	
 
create table	min.xf_df_asset
(	
 	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50) 											,
	min_stat					varchar(50)												,
	asset_ix					numeric(18,0)											,
	asset_cd					varchar(20)												,
	asset_title				varchar(100)											,
	co_ix						numeric(18,0)											,
	acyear_ix				numeric(18,0)											,
	ca_asset_gr_ix 	 	numeric(18,0)											,
	it_asset_gr_ix			numeric(18,0)											,
	org_location_ix		numeric(18,0)											,
	inv_no					varchar(20)												,
	inv_dt					date														,
	purch_dt					date														,
	instal_dt				date														,
	manufacturer			varchar(50)												,
	supplier					varchar(50)												,
	guarentee				varchar(50)												,
	is_new					varchar(3)												,
	asset_ty					varchar(3)												,
	tot_amt  				numeric(12,2)											,
	cost_ix 		 			numeric(18,0)											,
	narr						varchar(500) 											,	
	notes						varchar(500)											
 );

grant all on min.xf_df_asset to min_user ;
 

 
//////	Xfer Asset Addition Of Cost 

drop table	min.xf_df_asset_addcost	;	

create table	min.xf_df_asset_addcost	
(	
	addcost_ix				numeric(18,0)											,
	asset_ix					numeric(18,0)											,
	slno						numeric(5,0)											,
	ref_no					varchar(50)												,
	ref_dt					date														,
	add_amt					numeric(12,2)											,
	depr_method				varchar(3)												,
	depr_rt			 		numeric(6,2)											,
	depr_amt					numeric(12,2)											,
	depr_basis				varchar(3)												,
	exp_dt					date														,
	depr_fully_yn			varchar(3)												,	
	revalue_yn				varchar(3)												,
	resi_value_rt			numeric(6,2)											,
	resi_value_amt			numeric(12,2)											,
	narration				varchar(200)											,
	multi_shift				varchar(3)												,
	notes						varchar(500)											
);

grant all on min.xf_df_asset_addcost to min_user ;

 
 
//////	Xfer Asset Location

drop table	min.xf_df_asset_loc	;	

create table	min.xf_df_asset_loc
(	
	asset_loc_ix			numeric(18,0)											,
	asset_ix					numeric(18,0)											,
	slno						numeric(5,0)											,
	xfer_dt					date														,
	location_ix				numeric(18,0)											,
	narration				varchar(200)											,
	notes						varchar(500)											
);

grant all on min.xf_df_asset_loc to min_user ;


 
//////	Xfer Asset Disposal

drop table	min.xf_df_asset_disposal	;	

create table	min.xf_df_asset_disposal	
(	
	disposal_ix				numeric(18,0)											,
	addcost_ix				numeric(18,0)											,
	asset_ix					numeric(18,0)											,
	slno						numeric(5,0)											,
	ref_no					varchar(50)												,
	ref_dt					date														,
	cost_of_sale			numeric(12,2)											,
	dep_upto_dt				numeric(12,2)											,
	disposal_amt			numeric(12,2)											,
	narration				varchar(200)											,
	notes						varchar(500)											
);

grant all on min.xf_df_asset_disposal to min_user ;

 
 
////drop table	min.xf_tr_asset_depr	;	
////
////create table	min.xf_tr_asset_depr
////(	
//// 	min_uid					varchar(50)		not null	default current user	,
////	min_mid					varchar(50) 				,
////	min_stat					varchar(50)					,
////	depr_ix					numeric(18,0)	not null	,
////	co_ix						numeric(18,0)				,
////	acyear_ix				numeric(18,0)				,
////	asset_gr_ix				numeric(18,0)				,
////	ref_no					varchar(50)					,
////	ref_dt					date							,
////	tot_depr_amt			numeric(12,2)				,
////	asset_gr_type			varchar(3)					,
////	narration				varchar(2000)				,
////	notes						varchar(500)				,
////	day_nos						numeric(12,2)			,
////);
////
////grant all on min.xf_tr_asset_depr to min_user ;
//// 
////
////
//// 
////drop table	min.xf_tr_asset_depr_detl	;	
////
////create table	min.xf_tr_asset_depr_detl
////(	
////	depr_detl_ix			numeric(18,0)	not null	,
////	depr_ix					numeric(18,0)				,
////	slno						numeric(5,0)				,
////	asset_ix					numeric(18,0)				,
////	location_ix				numeric(18,0)				,
////	last_gen_dt				date							,
////	gen_dt					date							,
////	op_value					numeric(12,2)				,
////	depr_rt					numeric(12,2)				,
////	depr_amt					numeric(12,2)				,
////	clos_value				numeric(12,2)				,
////	narration				varchar(200)				,
////	notes						varchar(500)				,
////	co_ix		  			 		numeric(18,0)											,
////	acyear_ix   				numeric(18,0)											,
////	asset_gr_ix 		  		numeric(18,0)											,
//// 	addcost_ix					numeric(18,0)											,
//// 	disposal_ix					numeric(18,0)											,
////	cost_ix			   		numeric(18,0)											,
////	depr_method					varchar(3)												,
////	depr_basis					varchar(3)												,
////	day_nos						numeric(12,2)											,
////	op_wdv_amt					numeric(12,2)											,  
////	depr_ba						numeric(12,2)											,
////	clo_wdv_amt					numeric(12,2)											,  
////	revalue_yn					varchar(3)												,	
////	depr_fully_yn				varchar(3)												,	
////	row_type						varchar(3)													
////);
////
////grant all on min.xf_tr_asset_depr_detl to min_user ;



//////============================================================================

//////	Insert Data In Tables Created By xf


//////	Location Data Xfer

truncate table	min.xf_df_location	;	

insert into		min.xf_df_location		
(			location_title			
)				
select distinct	loc_desc						
from		min.xf_ast_dtl		
;

update	min.xf_df_location	
set		min_mid = 'd_df_location_1'	
;

commit ;	


//////	Asset Group Data Xfer

truncate table	min.xf_df_asset_gr	;	

insert into		min.xf_df_asset_gr		
(			asset_gr_title			
)				
select distinct	asset_gr_desc						
from		min.xf_ast_dtl		
;

update	min.xf_df_asset_gr	
set		min_mid = 'd_df_asset_gr_1'	
;

commit ;	



//////============================================================================

//////	Generating Primary Key



//////	Location IX Generation

update	min.xf_df_location	
set		location_ix = 100000021 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( location_ix )	
								from		min.xf_df_location	
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;	



//////	Asset Group IX Generation

update	min.xf_df_asset_gr	
set		asset_gr_ix = 100000185 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( asset_gr_ix )	
								from		min.xf_df_asset_gr	
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;	



//////	Asset IX Generation

update	min.xf_ast_dtl	
set		asset_ix = 100003634 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( asset_ix )	
								from		min.xf_ast_dtl	
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;	



//////============================================================================

//////	Add IX Columns

alter table	min.xf_ast_dtl		
add	
(	
	co_ix						numeric(18,0) 				,
	acyear_ix				numeric(18,0) 				,
	location_ix				numeric(18,0) 				,
	asset_gr_ix				numeric(18,0) 				,
	asset_ix					numeric(18,0) 				,
	addcost_ix				numeric(18,0) 				, 				
	asset_loc_ix			numeric(18,0)				,
	disposal_ix				numeric(18,0)				
);		



//////============================================================================

//////	Update Xfer Tables	



//////	Update co_ix	

update	min.xf_ast_dtl			
set		co_ix =	(	select	co_ix 	
							from		min.df_co	
							where		co_cd = 'MGM'	
						)	
where		co_ix is null		
;

commit	;	
 


//////	Update acyear_ix	

update	min.xf_ast_dtl, min.df_acyear		
set		min.xf_ast_dtl.acyear_ix =	min.df_acyear.acyear_ix
where		(min.xf_ast_dtl.aquisition_date >= min.df_acyear.from_dt)	
and		(min.xf_ast_dtl.aquisition_date <= min.df_acyear.to_dt) 	
and		(min.xf_ast_dtl.acyear_ix is null)		
;

commit	;	
 


//////	Update location_ix	

update	min.xf_ast_dtl, min.xf_df_location		
set		min.xf_ast_dtl.location_ix =	min.xf_df_location.location_ix	
where		(min.xf_ast_dtl.loc_desc =	min.xf_df_location.location_title)	
and		(min.xf_ast_dtl.location_ix is null)		
;

commit	;	
 


//////	Update asset_gr_ix	
 
update	min.xf_ast_dtl, min.xf_df_asset_gr		
set		min.xf_ast_dtl.asset_gr_ix =	min.xf_df_asset_gr.asset_gr_ix	
where		(min.xf_ast_dtl.asset_gr_desc =	min.xf_df_asset_gr.asset_gr_title)	
and		(min.xf_ast_dtl.asset_gr_ix is null)		
;

commit	;	



//////	Addition Of Cost IX Generation

update	min.xf_ast_dtl	
set		addcost_ix = 100001378 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( addcost_ix )	
								from		min.xf_ast_dtl	
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;	



//////	Location Movement IX Generation

update	min.xf_ast_dtl		
set		asset_loc_ix = 100002506 + number(*)	
;

update	minsys.min_seq	
set		seq_value =	(	select	max( asset_loc_ix )	
								from		min.min.xf_ast_dtl		
							)	
where		upper(seq_name) = upper('site_seq')	
;

commit	;	



//////	Update asset_ix	
 
update	min.xf_ast_dtl, min.xf_df_asset		
set		min.xf_ast_dtl.asset_ix =	min.xf_df_asset.asset_ix	
where		(min.xf_ast_dtl.asset_desc =	min.xf_df_asset.asset_title)	
and		(min.xf_ast_dtl.asset_ix is null)		
;

commit	;	


update	min.xf_df_asset, min.xf_ast_dtl	
set		min.xf_df_asset.co_ix = min.xf_ast_dtl.co_ix,	
			min.xf_df_asset.acyear_ix = min.xf_ast_dtl.acyear_ix,	
			min.xf_df_asset.ca_asset_gr_ix = min.xf_ast_dtl.asset_gr_ix,	
			min.xf_df_asset.org_location_ix = min.xf_ast_dtl.location_ix		
where		(min.xf_df_asset.asset_ix = min.xf_ast_dtl.asset_ix)
;

commit	;	



//////============================================================================

//////	Asset Data Xfer

truncate table	min.xf_df_asset	;	

insert into		min.xf_df_asset		
(			min_mid						,	
			asset_ix						,	
			asset_title					,
			co_ix							,	
			acyear_ix					,	
			ca_asset_gr_ix				,	
			org_location_ix			,	
			inv_no						,
			inv_dt						,
			purch_dt						,
			instal_dt					,
			supplier						,
			is_new						,
			asset_ty						,
			tot_amt  					
)				
select	'd_df_asset_1'				,
			asset_ix						,
			asset_desc					,
			co_ix							,
			acyear_ix					,
			asset_gr_ix					,	
			location_ix					,	
			inv_no						,
			aquisition_date			,
			aquisition_date			,
			aquisition_date			,
			pur_from						,	
			'Y'							,	
			'O'							,	
			tot_cost_n					
from		min.xf_ast_dtl		
;

commit ;	



//////	Asset Addcost Data Xfer

truncate table	min.xf_df_asset_addcost	;	

insert into		min.xf_df_asset_addcost		
(			addcost_ix					,
			asset_ix						,
			slno							,	
			ref_no						,
			ref_dt						,
			add_amt						,
			depr_method					,
			depr_rt						,
			depr_amt						,
			depr_basis					,
			exp_dt						,
			depr_fully_yn				,
			revalue_yn					,
			resi_value_rt				,
			resi_value_amt				,
			multi_shift					
)			
select	addcost_ix					,
			asset_ix						,	
			1								,
			inv_no						,
			aquisition_date			,
			tot_cost_n					,
			'S'							,
			dep_rt_n						,
			0.00							,	
			'P'							,	
			date(null)					,
			'N'							,
			'N'							,
			0.00							,	
			0.00							,	
			'N'									
from		min.xf_ast_dtl		
;

commit ;	



//////	Asset Location Data Xfer

truncate table	min.xf_df_asset_loc	;	

insert into		min.xf_df_asset_loc		
(			asset_loc_ix				,
			asset_ix						,
			slno							,	
			xfer_dt						,
			location_ix					
)			
select	asset_loc_ix				,
			asset_ix						,	
			1								,
			aquisition_date			,
			location_ix					
from		min.xf_ast_dtl		
;

commit ;	



//////============================================================================

//////	Update min.xf_df_asset_addcost	
 
update	min.xf_df_asset_addcost		
set		depr_fully_yn = 'Y'
where		(depr_rt = 100.00)	
;

commit	;	



//////============================================================================

//////	Insert xf Tables Data Into Final Tables of AssetAge	



//////	Location Info.

truncate table	min.df_location	;	

insert into		min.df_location		
(			min_mid						,
			location_ix					,			
			location_cd					,
			location_title				,	
			location_site				,	
			notes							
)				
select 	min_mid						,
			location_ix					,			
			location_cd					,
			location_title				,	
			location_site				,	
			notes							
from		min.xf_df_location		
;

commit ;	



//////	Asset Group Info.

truncate table	min.df_asset_gr	;	

insert into		min.df_asset_gr		
(			min_mid						,
			asset_gr_ix					,			
			asset_gr_cd					,
			asset_gr_title				,	
			asset_gr_type				,	
			asset_gr_categ				,	
			depr_method					,
			depr_rt						,
			depr_basis					,
			resi_value_rt				,
			est_life						,	
			multi_shift					,
			notes							
)				
select 	min_mid						,
			asset_gr_ix					,			
			asset_gr_cd					,
			asset_gr_title				,	
			asset_gr_type				,	
			asset_gr_categ				,	
			depr_method					,
			depr_rt						,
			depr_basis					,
			resi_value_rt				,
			est_life						,	
			multi_shift					,
			notes							
from		min.xf_df_asset_gr		
;

commit ;	



//////	Asset Info.

truncate table	min.df_asset	;	

insert into		min.df_asset		
(			min_mid						,	
			asset_ix						,	
			asset_cd						,
			asset_title					,
			co_ix							,	
			acyear_ix					,	
			ca_asset_gr_ix				,	
			it_asset_gr_ix				,	
			org_location_ix			,	
			inv_no						,
			inv_dt						,
			purch_dt						,
			instal_dt					,
			manufacturer				,
			supplier						,
			guarentee					,
			is_new						,
			asset_ty						,
			tot_amt  					,	
			cost_ix						,
			narr							,
			notes							
)				
select	min_mid						,	
			asset_ix						,	
			asset_cd						,
			asset_title					,
			co_ix							,	
			acyear_ix					,	
			ca_asset_gr_ix				,	
			it_asset_gr_ix				,	
			org_location_ix			,	
			inv_no						,
			inv_dt						,
			purch_dt						,
			instal_dt					,
			manufacturer				,
			supplier						,
			guarentee					,
			is_new						,
			asset_ty						,
			tot_amt  					,	
			cost_ix						,
			narr							,
			notes							
from		min.xf_df_asset		
;

commit ;	



//////	Asset Addcost Details	

truncate table	min.df_asset_addcost	;	

insert into		min.df_asset_addcost		
(			addcost_ix					,
			asset_ix						,
			slno							,	
			ref_no						,
			ref_dt						,
			add_amt						,
			depr_method					,
			depr_rt						,
			depr_amt						,
			depr_basis					,
			exp_dt						,
			depr_fully_yn				,
			revalue_yn					,
			resi_value_rt				,
			resi_value_amt				,
			narration					,
			multi_shift					,
			notes							
)			
select	addcost_ix					,
			asset_ix						,
			slno							,	
			ref_no						,
			ref_dt						,
			add_amt						,
			depr_method					,
			depr_rt						,
			depr_amt						,
			depr_basis					,
			exp_dt						,
			depr_fully_yn				,
			revalue_yn					,
			resi_value_rt				,
			resi_value_amt				,
			narration					,
			multi_shift					,
			notes							
from		min.xf_df_asset_addcost		
;

commit ;	



//////	Asset Location Details	

truncate table	min.df_asset_loc	;	

insert into		min.df_asset_loc		
(			asset_loc_ix				,
			asset_ix						,
			slno							,	
			xfer_dt						,
			location_ix					,
			narration					,
			notes							
)			
select	asset_loc_ix				,
			asset_ix						,
			slno							,	
			xfer_dt						,
			location_ix					,
			narration					,
			notes							
from		min.xf_df_asset_loc		
;

commit ;	



//////============================================================================


// //  SQL's For WorkShop : Software for Workshop Management  // //

//	//	Latest Updation On : 19th Apr 2004



//Item Information

drop table	min.df_item	;

create table	min.df_item					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_ix				numeric(18,0)	not null								,
	item_cd				varchar(20)												,
	item_title			varchar(100)	not null								,  
	item_uom				varchar(10)												,
	item_type			varchar(10)												,
	min_qnty				numeric(18,4)											,
	max_qnty				numeric(18,4)											,
	rol_qnty				numeric(18,4)											,
	ord_qnty				numeric(18,4)											,
	notes					varchar(500)											,
	primary key (item_ix)			
);

grant all on min.df_item to min_user		;	

create unique index item_cd 
	on min.df_item (item_cd asc)	;

create unique index item_title 
	on min.df_item (item_title asc)	;



//Item Rate Information

drop table	min.df_item_rt	;

create table	min.df_item_rt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_rt_ix			numeric(18,0)	not null								,
	item_ix				numeric(18,0)	not null								,
	eff_fr_dt			date														,
	item_rt				numeric(12,2)											,  
	notes					varchar(500)											,
	primary key (item_rt_ix)													,
	foreign key itrt_item_fk (item_ix)	references min.df_item (item_ix)		
);

grant all on min.df_item_rt to min_user		;	

create unique index item_ix_eff_fr_dt 
	on min.df_item_rt (item_ix, eff_fr_dt asc)	;



//Labour Group Information

drop table	min.df_labour_gr	;

create table	min.df_labour_gr					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	labour_gr_ix		numeric(18,0)	not null								,
	labour_gr_cd		varchar(20)												,
	labour_gr_title	varchar(100)											,  
	notes					varchar(500)											,
	primary key (labour_gr_ix)			
);

grant all on min.df_labour_gr to min_user		;	

create unique index labour_gr_cd 
	on min.df_labour_gr (labour_gr_cd asc)	;



//Labour Information

drop table	min.df_labour	;

create table	min.df_labour					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	labour_ix			numeric(18,0)	not null								,
	labour_cd			varchar(20)												,
	labour_title		varchar(2000)											,  
	labour_gr_ix		numeric(18,0)											,
	notes					varchar(500)											,
	primary key (labour_ix)														,
	foreign key lab_labour_gr_fk (labour_gr_ix)	references min.df_labour_gr (labour_gr_ix)		
);

grant all on min.df_labour to min_user		;	

create unique index labour_cd 
	on min.df_labour (labour_cd asc)	;


//Labour Rate Information

drop table	min.df_labour_rt	;

create table	min.df_labour_rt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	labour_rt_ix		numeric(18,0)	not null								,
	labour_ix			numeric(18,0)	not null								,
	eff_fr_dt			date														,
	labour_rt			numeric(12,2)											,  
	notes					varchar(500)											,
	primary key (labour_rt_ix)													,
	foreign key labrt_labour_fk (labour_ix)	references min.df_labour (labour_ix)		
);

grant all on min.df_labour_rt to min_user		;	

create unique index labour_ix_eff_fr_dt 
	on min.df_labour_rt (labour_ix, eff_fr_dt asc)	;



//Customer Information

drop table	min.df_cust	;

create table	min.df_cust					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cust_ix				numeric(18,0)	not null								,
	cust_cd				varchar(20)												,
	cust_title			varchar(100)											,  
	cust_addr			varchar(500)											,  
	notes					varchar(500)											,
	primary key (cust_ix)			
);

grant all on min.df_cust to min_user		;	

create unique index cust_cd 
	on min.df_cust (cust_cd asc)	;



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
	chasis_no			varchar(100)											,  
	engine_no			varchar(100)											,  
	reg_no				varchar(100)											,  
	reg_dt				date														,  
	dely_dt				date														,  
	serial_no			varchar(100)											,  
	model					varchar(100)											,  
	make					varchar(100)											,  
	cust_ix				numeric(18,0)											,
	veh_ac_ix			numeric(18,0)											,
	repair_pm			numeric(12,2)											,
	notes					varchar(500)											,
	primary key (veh_ix)															,
	foreign key vh_cust_fk (cust_ix)	references min.df_cust (cust_ix)	,	
	foreign key vh_veh_ac_fk (veh_ac_ix)	references min.df_ac (ac_ix)	
);

grant all on min.df_veh to min_user		;	

create unique index veh_cd 
	on min.df_veh (veh_cd asc)	;



//Spare Purchase Bill Details

drop table min.tr_purch ;

create table min.tr_purch
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	purch_ix					numeric(18,0)	not null								,
	docno						varchar(20)												,
	docdt						date														,
	co_ix						numeric(18,0)											,
	pb_ix						numeric(18,0)											,
	dr_ac_ix					numeric(18,0)											,
	cr_ac_ix					numeric(18,0)											,
	fa_ix						numeric(18,0)											,
	gross_amt				numeric(12,2)											,
	other_adj				numeric(12,2)											,
	net_amt					numeric(12,2)											,
	narration				varchar(2000)											,
	adj_id					numeric(18,0)											,
	godown_ix				numeric(18,0)											,
	ac_docno					varchar(20)												,
	ac_docdt					date														,
	primary key (purch_ix) 															,
	foreign key ph_co_fk (co_ix)	references min.df_co (co_ix)			,
	foreign key ph_pb_fk (pb_ix)	references min.df_pb (pb_ix)			,
	foreign key ph_dr_ac_fk (dr_ac_ix)	references min.df_ac (ac_ix)	,
	foreign key ph_cr_ac_fk (cr_ac_ix)	references min.df_ac (ac_ix)	,
	foreign key ph_godown_fk (godown_ix)	references min.df_godown (godown_ix)	
 );

grant all on min.tr_purch to min_user	;


drop table min.tr_purch_detl ;

create table min.tr_purch_detl
(
	purch_detl_ix			numeric(18,0)	not null								,
	purch_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	amt						numeric(12,2)											,
	narration				varchar(200)											,
	itld_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	primary key (purch_detl_ix) 													,
	foreign key pd_master_fk (purch_ix)	references min.tr_purch (purch_ix)	,		
	foreign key pd_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.tr_purch_detl to min_user	;



//Job Details

drop table min.tr_job ;
 
create table min.tr_job
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	job_ix					numeric(18,0)	not null								,
	job_no					varchar(20)												,
	job_dt					date														,
	co_ix						numeric(18,0)											,
	veh_ix					numeric(18,0)											,
	cust_ix					numeric(18,0)											,
	km_reading				numeric(18,4)											,
	job_desc					varchar(2000)											,
	active_yn				varchar(3)												,
	notes						varchar(500)											,
	primary key (job_ix) 															,
	foreign key job_co_fk (co_ix)	references min.df_co (co_ix)			,
	foreign key job_veh_fk (veh_ix)	references min.df_veh (veh_ix)	,
	foreign key job_cust_fk (cust_ix)	references min.df_cust (cust_ix)		
);

grant all on min.tr_job to min_user	;

create unique index job_no 
	on min.tr_job (job_no asc)	;



//Spare Issue Details

drop table min.tr_issue ;
 
create table min.tr_issue
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	issue_ix					numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	tot_amt					numeric(12,2)											,
	narration				varchar(2000)											,
	job_ix					numeric(18,0)											,
	veh_ix					numeric(18,0)											,
	godown_ix				numeric(18,0)											,
	primary key (issue_ix)															,
	foreign key ih_co_fk (co_ix)	references min.df_co (co_ix)			,
	foreign key ih_job_fk (job_ix)	references min.tr_job (job_ix)	,
	foreign key ih_veh_fk (veh_ix)	references min.df_veh (veh_ix)	,
	foreign key ih_godown_fk (godown_ix)	references min.df_godown (godown_ix)	
);
 
grant all on min.tr_issue to min_user	;


drop table min.tr_issue_detl ;

create table min.tr_issue_detl
(
	issue_detl_ix			numeric(18,0)	not null								,
	issue_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	amt						numeric(12,2)											,
	narration				varchar(200)											,
	labour_ix				numeric(18,0)											,
	itld_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	job_ix					numeric(18,0)											,
	primary key (issue_detl_ix)													,
	foreign key id_master_fk (issue_ix)	references min.tr_issue (issue_ix)	,
	foreign key id_item_fk (item_ix)	references min.df_item (item_ix)			,
	foreign key id_job_fk (job_ix)	references min.tr_job (job_ix)			,
	foreign key id_labour_fk (labour_ix)	references min.df_labour (labour_ix)	
);

grant all on min.tr_issue_detl to min_user	;



//Labour Done Details

drop table min.tr_job_labour ;
 
create table min.tr_job_labour
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	job_labour_ix			numeric(18,0)	not null								,
	job_ix					numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	slno						numeric(5,0)											,
	docno						varchar(20)												,
	docdt						date														,
	labour_ix				numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	amt						numeric(12,2)											,
	compl_dt					date														,
	primary key (job_labour_ix)													,
	foreign key jl_co_fk (co_ix)	references min.df_co (co_ix)			,
	foreign key jl_job_fk (job_ix)	references min.tr_job (job_ix)	,
	foreign key jl_labour_fk (labour_ix)	references min.df_labour (labour_ix)	
);

grant all on min.tr_job_labour to min_user	;



//Job Bill Details

drop table min.tr_jbill ;
 
create table min.tr_jbill
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	jbill_ix					numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	job_ix					numeric(18,0)											,
	veh_ix					numeric(18,0)											,
	cust_ix					numeric(18,0)											,
	item_amt					numeric(12,2)											,
	labour_amt				numeric(12,2)											,
	tot_bill_amt			numeric(12,2)											,
	narration				varchar(2000)											,
	pb_ix						numeric(18,0)											,
	veh_ac_ix				numeric(18,0)											,
	store_ac_ix				numeric(18,0)											,
	labour_ac_ix			numeric(18,0)											,
	fa_ix						numeric(18,0)											,
	adj_id					numeric(18,0)											,
	primary key (jbill_ix)															,
	foreign key jbh_co_fk (co_ix)	references min.df_co (co_ix)			,
	foreign key jbh_job_fk (job_ix)	references min.tr_job (job_ix)	,
	foreign key jbh_veh_fk (veh_ix)	references min.df_veh (veh_ix)	,
	foreign key jbh_cust_fk (cust_ix)	references min.df_cust (cust_ix)		,			
	foreign key jbh_pb_fk (pb_ix)	references min.df_pb (pb_ix)					,
	foreign key jbh_veh_ac_fk (veh_ac_ix)	references min.df_ac (ac_ix)		,
	foreign key jbh_str_ac_fk (store_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key jbh_lab_ac_fk (labour_ac_ix)	references min.df_ac (ac_ix)		
);
 
grant all on min.tr_jbill to min_user	;


drop table min.tr_jbill_item ;

create table min.tr_jbill_item
(
	jbill_item_ix			numeric(18,0)	not null								,
	jbill_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	amt						numeric(12,2)											,
	narration				varchar(200)											,
	part_no					varchar(20)												,
	primary key (jbill_item_ix)													,
	foreign key jbi_master_fk (jbill_ix)	references min.tr_jbill (jbill_ix)	,
	foreign key jbi_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.tr_jbill_item to min_user	;


drop table min.tr_jbill_labour ;

create table min.tr_jbill_labour
(
	jbill_labour_ix		numeric(18,0)	not null								,
	jbill_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	labour_ix				numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	amt						numeric(12,2)											,
	narration				varchar(200)											,
	primary key (jbill_labour_ix)													,
	foreign key jbl_master_fk (jbill_ix)	references min.tr_jbill (jbill_ix)	,
	foreign key jbl_labour_fk (labour_ix)	references min.df_labour (labour_ix)	
);

grant all on min.tr_jbill_labour to min_user	;



////---------------------------------------------------------------	



//Tyre Information

drop table	min.df_tyre	;

create table	min.df_tyre					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	tyre_ix				numeric(18,0)	not null								,
	tyre_no				varchar(20)												,
	tyre_size			varchar(100)											,  
	tyre_make			varchar(100)											,  
	item_ix				numeric(18,0)											,
	notes					varchar(500)											,
	primary key (tyre_ix)														,
	foreign key tyre_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.df_tyre to min_user		;	

create unique index tyre_no 
	on min.df_tyre (tyre_no asc)	;



//Tyre Mount/Dismount Details

drop table	min.tr_tyre_mount	;

create table	min.tr_tyre_mount					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	tyre_mount_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	veh_ix				numeric(18,0)											,
	tyre_ix				numeric(18,0)											,
	m_docno				varchar(20)												,
	m_docdt				date														,
	m_km_read			numeric(18,0)											,
	d_docno				varchar(20)												,
	d_docdt				date														,
	d_km_read			numeric(18,0)											,
	km_run				numeric(18,0)											,
	tyre_pos				varchar(5)												,
	tyre_status			varchar(5)												,
	row_status			varchar(5)												,
	notes					varchar(500)											,
	primary key (tyre_mount_ix)												,
	foreign key tmd_co_fk (co_ix)	references min.df_co (co_ix)		,
	foreign key tmd_veh_fk (veh_ix)	references min.df_veh (veh_ix),
	foreign key tmd_tyre_fk (tyre_ix)	references min.df_tyre (tyre_ix)	
);

grant all on min.tr_tyre_mount to min_user		;	



////---------------------------------------------------------------	

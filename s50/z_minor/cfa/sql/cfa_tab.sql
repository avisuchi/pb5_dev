// //  C.F.A. : Transaction Tables For Job & Invoicing  // //


//Job Details

drop table	min.tr_job	;

create table	min.tr_job					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	job_ix				numeric(18,0)	not null								,
	job_type				varchar(3)												,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	job_no				varchar(20)												,
	job_dt				date														,  
	vessel				varchar(50)												,
	voyage_no			varchar(50)												,
	rotation_no			varchar(50)												,
	goods_desc			varchar(500)											,
	lc_no					varchar(20)												,
	lc_dt					date														,  
	bl_no					varchar(20)												,
	bl_dt					date														,  
	ctd_no				varchar(20)												,
	ctd_dt				date														,  
	container_no		varchar(500)											,
	copy_doc_rcvd_dt	date														,  
	org_doc_rcvd_dt	date														,  
	bill_to_party_ix	numeric(18,0)											,
	notify_party_ix	numeric(18,0)											,
	loaded_on_dt		date														,  
	loaded_fr			varchar(50)												,
	gross_wt				numeric(12,4)											,
	cnf_value			numeric(12,2)											,
	cnf_unit				varchar(50)												,
	insu_rate			numeric(12,4)											,
	insu_amt				numeric(12,2)											,
	cif_value			numeric(12,2)											,
	exchg_rate			numeric(12,2)											,
	inr_value			numeric(12,2)											,
	vessel_arrival_dt	date														,  
	vessel_arrival_at	varchar(50)												,
	shipping_co			varchar(50)												,
	border				varchar(50)												,
	line_no				varchar(50)												,
	remarks				varchar(2000)											,
	pending_yn			varchar(3)												,
	job_status			varchar(3)												,
	notes					varchar(500)											,
	empty_container_ret_on				varchar(50)							,
	primary key (job_ix)															,
	foreign key job_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key job_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key job_notify_party_fk (notify_party_ix)	references min.df_ac (ac_ix)	,		
	foreign key job_bill_to_party_fk (bill_to_party_ix)	references min.df_ac (ac_ix)			
);

grant all on min.tr_job to min_user		;	

create unique index 	jobno_acyr_co		
	on	min.tr_job	( job_no, acyear_ix, co_ix )	;



//Invoice Template Info

drop table	min.df_template	;

create table	min.df_template					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	template_ix			numeric(18,0)	not null								,
	template_cd			varchar(20)												,
	template_title		varchar(100)											,
	template_type		varchar(3)												,
	co_ix					numeric(18,0)											,
	comm_rt				numeric(12,2)											,
	srvtax_rt			numeric(12,2)											,
	pb_ix					numeric(18,0)											,
	notes					varchar(500)											,
	primary key (template_ix)													,					
	foreign key th_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key th_pb_fk (pb_ix)	references min.df_pb (pb_ix)					
);

grant all on min.df_template to min_user		;	


drop table	min.df_template_detl	;

create table	min.df_template_detl					
(	
	template_detl_ix	numeric(18,0)	not null								,
	template_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_desc			varchar(500)											,
	item_type			varchar(3)												,
	ac_ix					numeric(18,0)											, 	
	narr					varchar(500)											,
	notes					varchar(500)											,
	primary key (template_detl_ix)											,		
	foreign key td_master_fk (template_ix)	references min.df_template (template_ix)	,		
	foreign key td_ac_fk (ac_ix)	references min.df_ac (ac_ix)					
);

grant all on min.df_template_detl to min_user		;	



//Invoice Details

drop table	min.tr_inv	;

create table	min.tr_inv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inv_ix				numeric(18,0)	not null								,
	inv_no				varchar(20)												,
	inv_dt				date														,  
	co_ix					numeric(18,0)											,
	acyear_ix			numeric(18,0)											,
	job_ix				numeric(18,0)											,
	ac_ix					numeric(18,0)											,
	cf_amt				numeric(12,2)											,
	comm_rt				numeric(12,2)											,
	comm_amt				numeric(12,2)											,
	srvtax_rt			numeric(12,2)											,
	srvtax_amt			numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(2000)											,
	pb_ix					numeric(18,0)											,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	template_ix			numeric(18,0)											, 
	template_type		varchar(3)												, 
	notes					varchar(500)											,
	primary key (inv_ix)															,
	foreign key ih_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key ih_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,			
	foreign key ih_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,	
	foreign key ih_job_fk (job_ix)	references min.tr_job (job_ix)	,	
	foreign key ih_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)			
);

grant all on min.tr_inv to min_user		;	

create unique index 	invno_acyr_co		
	on	min.tr_inv	( inv_no, acyear_ix, co_ix )	;


drop table	min.tr_inv_detl	;

create table	min.tr_inv_detl					
(	
	inv_detl_ix			numeric(18,0)	not null								,
	inv_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_desc			varchar(500)											,
	item_type			varchar(3)												,
	ac_ix					numeric(18,0)											, 	
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	primary key (inv_detl_ix)													,		
	foreign key id_master_fk (inv_ix)	references min.tr_inv (inv_ix)	,	
	foreign key id_ac_fk (ac_ix)	references min.df_ac (ac_ix)			
);

grant all on min.tr_inv_detl to min_user		;	

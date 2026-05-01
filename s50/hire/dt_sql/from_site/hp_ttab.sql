// //  Transaction Tables For New Hire Purchase System  // //


//Agreement Details

//drop table	min.tr_agrmnt	;

create table	min.tr_agrmnt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	agrmnt_ix			numeric(18,0)	not null								,
	agrmnt_no			varchar(20)												,
	agrmnt_dt			date														,  
	trnty_ix				numeric(18,0)											,
	co_ix					numeric(18,0)											,
	prop_ix				numeric(18,0)											,
	veri_rpt_ix			numeric(18,0)											,
	insco_ix				numeric(18,0)											,
	delr_ix				numeric(18,0)											,
	veh_ty_ix			numeric(18,0)											,
	veh_new_old			varchar(1)												,
	veh_no				varchar(50)												,
	veh_make				varchar(50)												,
	veh_model			varchar(50)												,
	veh_eng_no			varchar(50)												,
	veh_chasis_no		varchar(50)												,
	no_of_instl			numeric(5,0)											,			
	hire_period			numeric(5,2)											,
	hire_perc			numeric(5,2)											,
	irr_perc				numeric(5,2)											,
	asset_amt			numeric(12,2)											,
	initial_hire		numeric(12,2)											,
	finance_amt			numeric(12,2)											,
	hire_chrg			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	tot_outst			numeric(12,2)											,
	tot_insu_amt		numeric(12,2)											,
	comncg_from			varchar(200)											,
	remark				varchar(2000)											,
	old_agrmnt_ix_1	numeric(18,0)											,
	old_agrmnt_ix_2	numeric(18,0)											,
	ins_to_do			varchar(1)												,
	revised				varchar(1)												,
	multi_sch			varchar(1)												,
	is_running			varchar(1)												,
	is_status			varchar(1)												,
	prv_agrmnt			numeric(18,0)											,		
	pb_ix					numeric(18,0)											,		
	rcv_dr_ac_ix		numeric(18,0)											,		
	rcv_cr_ac_ix		numeric(18,0)											,		
	pay_dr_ac_ix		numeric(18,0)											,		
	pay_cr_ac_ix		numeric(18,0)											,		
	fa_ix					numeric(18,0)											,		
	narration			varchar(2000)											,
	notes					varchar(1000)											,
	cust_ix				numeric(18,0)											,
	intr_cust_ix		numeric(18,0)											,
	guar_cust_ix		numeric(18,0)											,
	dlr_cust_ix			numeric(18,0)											,
	primary key (agrmnt_ix)														,
	foreign key ag_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key ag_insco_fk (insco_ix)	references min.df_cust (cust_ix),						
	foreign key ag_delr_fk (delr_ix)	references min.df_cust (cust_ix),					
	foreign key ag_veh_ty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix),						
	foreign key ag_trnty_fk (trnty_ix)	references min.df_trnty (trnty_ix),						
	foreign key ag_pb_fk (pb_ix)	references min.df_pb (pb_ix),	
	foreign key ag_cust_fk (cust_ix)	references min.df_cust (cust_ix),		
	foreign key ag_intr_cust_fk (intr_cust_ix)	references min.df_cust (cust_ix),	
	foreign key ag_guar_cust_ix (guar_cust_ix)	references min.df_cust (cust_ix),	
	foreign key ag_dlr_cust_ix (dlr_cust_ix)		references min.df_cust (cust_ix)			
);

grant all on min.tr_agrmnt to min_user		;	


//drop table	min.tr_agrmnt_detl	;

create table	min.tr_agrmnt_detl					
(	
	agrmnt_detl_ix		numeric(18,0)	not null								,
	agrmnt_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	instl_slno			numeric(5,0)											,
	inex_ix				numeric(18,0)											,
	cust_ix				numeric(18,0)											,
	amt					numeric(12,2)											,
	due_dt				date														,  
	pdc_cash				varchar(1)												,
	pdc_no				varchar(20)												,
	pdc_dt				date														,  
	bank_details		varchar(500)											,
	rcvbl_paybl			varchar(1)												,
	inex_ty				varchar(3)												, 
	inex_type			varchar(1)												, 
	dr_ac_ix				numeric(18,0)											,		
	cr_ac_ix				numeric(18,0)											,		
	user_dr				numeric(18,0)											,										
	user_cr				numeric(18,0)											,											
	mis_yn				varchar(1)												,	
	fapost_yn			varchar(1)												,	
	narration			varchar(2000)											,
	notes					varchar(500)											,
	incl_in_instl_yn	varchar(1)												,	
	fa_ix					numeric(18,0)											,		
	primary key (agrmnt_detl_ix)												,		
	foreign key agd_master_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,				
	foreign key agd_inex_fk (inex_ix)	references min.df_inex (inex_ix)				,							
	foreign key agd_drac_fk (dr_ac_ix)	references min.df_ac (ac_ix)					,		
	foreign key agd_crac_fk (cr_ac_ix)	references min.df_ac (ac_ix)							
);

grant all on min.tr_agrmnt_detl to min_user		;	


//drop table	min.tr_agrmnt_cust	;

create table	min.tr_agrmnt_cust					
(	
	agrmnt_cust_ix		numeric(18,0)	not null								,
	agrmnt_ix			numeric(18,0)											,
	slno					numeric(5,0)											,
	cust_cd				varchar(20)												,
	cust_title			varchar(100)											,
	cust_ix				numeric(18,0)											,
	cust_ty_ix			numeric(18,0)											,
	cust_ty_cd			varchar(20)												,
	area_ix				numeric(18,0)											,
	status				varchar(1)												,
	notes					varchar(500)											,
	primary key (agrmnt_cust_ix)												,
	foreign key agc_master_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,				
	foreign key agc_cust_fk (cust_ix)	references min.df_cust (cust_ix)				,		
	foreign key agc_area_fk (area_ix)	references min.df_area (area_ix)				,		
	foreign key agc_cust_ty_fk (cust_ty_ix)	references min.df_cust_ty (cust_ty_ix)			
); 

grant all on min.tr_agrmnt_cust to min_user		;	


//drop table	min.tr_agrmnt_doc	;

create table	min.tr_agrmnt_doc					
(	
	agrmnt_doc_ix		numeric(18,0)	not null								,
	agrmnt_ix			numeric(18,0)											,
	slno					numeric(5,0)											,
	doc_title			varchar(100)											,
	rcvbl_on				date														,  
	recvd_on				date														,  
	recvd_yn				varchar(1)												,
	notes					varchar(500)											,
	primary key (agrmnt_doc_ix)												,
	foreign key agdoc_master_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)							
);

grant all on min.tr_agrmnt_doc to min_user		;	


//Voucher Details

//drop table	min.tr_fa	;

create table	min.tr_fa					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	fa_ix					numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	ref_no				varchar(20)												,
	fa_date				date														,  
	narration     		varchar(2000) 											,
	notes		 			varchar(500) 											,
	acyear_ix	  		numeric(18,0) 											,
	primary key (fa_ix)															,
	foreign key fh_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key fh_pb_fk (pb_ix)	references min.df_pb (pb_ix)							
);

grant all on min.tr_fa to min_user		;	


//drop table	min.tr_fa_detl	;

create table	min.tr_fa_detl					
(	
	fa_detl_ix			numeric(18,0)	not null								,
	fa_ix					numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	ac_ix					numeric(18,0)											,
	drcr					char(1)													,
	amt					numeric(15,2)											,
	narration			varchar(2000)											,
	notes					varchar(500) 											,
	cq_no		 			varchar(20)												,
	cq_clg_dt			date														,
	cost_ix		  		numeric(18,0)											,
	adj_id				numeric(18,0) 											,
	orig_adj_id			numeric(18,0) 											,
	print_summary		varchar(10)												,
	agrmnt_detl_ix		numeric(18,0) 											,
	agrmnt_ix			numeric(18,0) 											,
	inex_ix				numeric(18,0) 											,
	fa_date				date														,			
	ref_no				varchar(30)												,
	primary key (fa_detl_ix)													,
	foreign key fd_master_fk (fa_ix)	references min.tr_fa (fa_ix)	,		
	foreign key fd_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,
	foreign key fd_cost_fk (cost_ix)	references min.df_cost (cost_ix)		,
	foreign key fd_agd_fk (agrmnt_detl_ix)	references min.tr_agrmnt_detl (agrmnt_detl_ix)		
);

grant all on min.tr_fa_detl to min_user		;	

create index	fa_agrmnt_detl_ix
	on	min.tr_fa_detl	(agrmnt_detl_ix)	;


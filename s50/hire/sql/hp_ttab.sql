// //  Transaction Tables For New Hire Purchase System  // //

//	//	Latest Updation On : 20th Sep 2002


//Agreement Details

drop table	min.tr_agrmnt	;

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
	ter_date				date														,
	ter_type				varchar(1)												,	
	primary key (agrmnt_ix)														,
	foreign key ag_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key ag_prop_fk (prop_ix)	references min.tr_prop (prop_ix)					,					
	foreign key ag_vr_fk (veri_rpt_ix)	references min.tr_veri_rpt (veri_rpt_ix)	,					
	foreign key ag_insco_fk (insco_ix)	references min.df_cust (cust_ix)				,						
	foreign key ag_delr_fk (delr_ix)	references min.df_cust (cust_ix)					,					
	foreign key ag_veh_ty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)	,						
	foreign key ag_trnty_fk (trnty_ix)	references min.df_trnty (trnty_ix)			,						
	foreign key ag_pb_fk (pb_ix)	references min.df_pb (pb_ix)							,	
	foreign key ag_cust_fk (cust_ix)	references min.df_cust (cust_ix)					,		
	foreign key ag_intr_cust_fk (intr_cust_ix)	references min.df_cust (cust_ix)	,	
	foreign key ag_guar_cust_ix (guar_cust_ix)	references min.df_cust (cust_ix)	,	
	foreign key ag_dlr_cust_ix (dlr_cust_ix)		references min.df_cust (cust_ix)			
);

grant all on min.tr_agrmnt to min_user		;	

create unique index 	agr_no_co_ix		
	on	min.tr_agrmnt	( agrmnt_no, co_ix )	;


drop table	min.tr_agrmnt_detl	;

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


drop table	min.tr_agrmnt_cust	;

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


drop table	min.tr_agrmnt_doc	;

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


//Insurance Policy 

drop table	min.tr_insu	;

create table	min.tr_insu					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	insu_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	agrmnt_ix			numeric(18,0)	not null								,
	asset_amt			numeric(12,2)											,
	notes					varchar(1000)											,
	primary key (insu_ix)														,
	foreign key ins_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key ins_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)			
);	

grant all on min.tr_insu to min_user	;	


drop table	min.tr_insu_detl	;

create table	min.tr_insu_detl					
(	
	insu_detl_ix		numeric(18,0)	not null								,
	insu_ix				numeric(18,0)	not null								,
	agrmnt_detl_ix		numeric(18,0)											,
	slno					numeric(5,0)											,
	insu_slno			numeric(5,0)											,
	insu_no				varchar(50)												,
	ins_to_do			varchar(1)												,
	premium_amt			numeric(12,2)											,
	insco_cust_ix		numeric(18,0)											,
	agent_cust_ix		numeric(18,0)											,
	exp_dt				date														,  
	notes					varchar(500)											,
	insured_amt			numeric(12,2)											,	
	insu_dt				date														,	
	policy_recvd		varchar(1)												,	
	primary key (insu_detl_ix)													,		
	foreign key ins_master_fk (insu_ix)	references min.tr_insu (insu_ix)			,
	foreign key ins_insco_ix (insco_cust_ix)	references min.df_cust (cust_ix)	,		
	foreign key ins_agent_ix (agent_cust_ix)	references min.df_cust (cust_ix) 		
);	

grant all on min.tr_insu_detl to min_user	;	
	
create index ins_argmnt_detl_i on min.tr_insu_detl (agrmnt_detl_ix)	;


//Insurance Claims 

drop table	min.tr_insclm ;

create table min.tr_insclm 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	insclm_ix 			numeric(18,0)	not null								,           
	co_ix 				numeric(18,0)	not null								,           
	insclm_no 			varchar(50)												,           
	insclm_dt 			date														,           
	agrmnt_ix			numeric(18,0)	not null								,
	insu_detl_ix		numeric(18,0)											, 
	agrmnt_detl_ix		numeric(18,0)											, // fresh posting from here
	inex_ix				numeric(18,0)											,
	cust_ix 				numeric(18,0)											,           
	insco_cust_ix 		numeric(18,0)											,           
	agent_cust_ix 		numeric(18,0)											,           
	intmtn_dt 			date														,           
	acdnt_dt 			date														,           
	survey_dt 			date														,           
	paper_dt 			date														,           
	vch_dt	 			date														,           
	chq_dt	 			date														,           
	chq_no	 			varchar(50)												,           
	pending_paper		varchar(2000)											,           
	claim_amt			numeric(12,2)											,
	passed_amt			numeric(12,2)											,
	remarks     		varchar(2000)											,
	notes     			varchar(500)											,
	insclm_status		varchar(3)												,	
	primary key (insclm_ix)														,		
	foreign key inc_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key inc_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,			
	foreign key inc_cust_ix (cust_ix)	references min.df_cust (cust_ix)				,		
	foreign key inc_insco_ix (insco_cust_ix)	references min.df_cust (cust_ix)		,		
	foreign key inc_agent_ix (agent_cust_ix)	references min.df_cust (cust_ix)		,		
	foreign key inc_inex_ix (inex_ix)	references min.df_inex (inex_ix) 				
);	

grant all on min.tr_insclm to min_user		;	

create index inc_argmnt_detl_i on min.tr_insclm (agrmnt_detl_ix)	;

create unique index tr_insclm_u1 on min.tr_insclm( insclm_no, co_ix )	;	



//Dealer Bill Details 

drop table	min.tr_dlrbill ;

create table min.tr_dlrbill 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	dlrbill_ix 			numeric(18,0)	not null								,           
	dlrbill_no 			varchar(50)												,           
	dlrbill_dt 			date														,           
	co_ix 				numeric(18,0)	not null								,           
	agrmnt_ix			numeric(18,0)											,
	cust_ix 				numeric(18,0)											,           
	dlr_cust_ix 		numeric(18,0)											,           
	asset_amt			numeric(12,2)											,
	mr_no		 			varchar(50)												,           
	mr_dt		 			date														,           
	short_supply		varchar(2000)											,           
	incentive_amt		numeric(12,2)											,
	delivery_dt			date														,           
	remarks     		varchar(2000)											,
	notes     			varchar(500)											,
	primary key (dlrbill_ix)													,		
	foreign key dlr_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key dlr_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,			
	foreign key dlr_cust_ix (cust_ix)	references min.df_cust (cust_ix)				,		
	foreign key dlr_dlrcust_ix (dlr_cust_ix)	references min.df_cust (cust_ix)		
);	

grant all on min.tr_dlrbill to min_user		;	



// // //		H.P. : Tables For Legal Matters		// // //		 


//Leagl Suit Details 

drop table	min.tr_suit ;

create table min.tr_suit 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	suit_ix	 			numeric(18,0)	not null								,           
	suit_no 				varchar(50)												,           
	suit_dt	 			date														,           
	proc_ty				varchar(3)												,	
	co_ix 				numeric(18,0)											,           
	agrmnt_ix			numeric(18,0)											,
	cust_ix 				numeric(18,0)											,           
	advo_lper_ix		numeric(18,0)											,           
	arbt_lper_ix		numeric(18,0)											,           
	recv_lper_ix 		numeric(18,0)											,           
	ragt_lper_ix 		numeric(18,0)											,           
	suit_status			varchar(3)												,	
	notes     			varchar(500)											,
	primary key (suit_ix)														,			
	foreign key su_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key su_ag_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)			,			
	foreign key su_cust_fk (cust_ix)	references min.df_cust (cust_ix)					,			
	foreign key su_advo_lper_fk (advo_lper_ix)	references min.df_lper (lper_ix)	,					
	foreign key su_arbt_lper_fk (arbt_lper_ix)	references min.df_lper (lper_ix)	,					
	foreign key su_recv_lper_fk (recv_lper_ix)	references min.df_lper (lper_ix)	,						
	foreign key su_ragt_lper_fk (ragt_lper_ix)	references min.df_lper (lper_ix)						
);	

grant all on min.tr_suit to min_user		;	


drop table	min.tr_suit_step	;

create table	min.tr_suit_step					
(	
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	suit_step_ix		numeric(18,0)	not null								,	
	suit_ix				numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	hearing_dt			date														,	
	step_ix				numeric(18,0)											,	
	inex_ix 				numeric(18,0)											,           
	cust_rcvbl 			numeric(12,2)											,           
	advo_paybl 			numeric(12,2)											,           
	othr_expn 			numeric(12,2)											,           
	remarks				varchar(2000)											,			
	notes     			varchar(500)											,	
	agrmnt_detl_ix		numeric(18,0)											,           
	primary key (suit_step_ix)													,		
	foreign key sust_master_fk (suit_ix)	references min.tr_suit (suit_ix)		,			
	foreign key sust_step_fk (step_ix)	references min.df_step (step_ix)			,	
	foreign key sust_inex_fk (inex_ix)	references min.df_inex (inex_ix)					
);

grant all on min.tr_suit_step to min_user		;	


drop table	min.tr_suit_action	;

create table	min.tr_suit_action					
(	
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	suit_action_ix		numeric(18,0)	not null								,	
	suit_ix				numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	action_dt			date														,	
	action_ix			numeric(18,0)											,	
	suit_step_ix		numeric(18,0)											,	
	remarks				varchar(2000)											,			
	notes     			varchar(500)											,	
	primary key (suit_action_ix)												,		
	foreign key suac_master_fk (suit_ix)	references min.tr_suit (suit_ix)			,			
	foreign key suac_action_fk (action_ix)	references min.df_action (action_ix)	,				
	foreign key suac_suit_step_fk (suit_step_ix)	references min.tr_suit_step (suit_step_ix)	
);

grant all on min.tr_suit_action to min_user		;	


//Advocate Bill Details 

drop table	min.tr_lbill	;

create table	min.tr_lbill					
(	
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	lbill_ix				numeric(18,0)	not null								,	
	lbill_no   			varchar(20)												,	
	lbill_dt				date														,	
	co_ix 				numeric(18,0)											,           
	recvd_dt				date														,	
	suit_ix				numeric(18,0)											,	
	bill_amt				numeric(12,2)											,	
	pass_amt				numeric(12,2)											,	
	remarks				varchar(2000)											,			
	notes     			varchar(500)											,	
	primary key (lbill_ix)														,	
	foreign key lbh_co_fk (co_ix)	references min.df_co (co_ix)		,				
	foreign key lbh_suit_fk (suit_ix)	references min.tr_suit (suit_ix)		
);

grant all on min.tr_lbill to min_user		;	


drop table	min.tr_lbill_detl	;

create table	min.tr_lbill_detl					
(	
	lbill_detl_ix		numeric(18,0)	not null								,	
	lbill_ix				numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	suit_step_ix		numeric(18,0)											,	
	step_bill_amt		numeric(12,2)											,	
	step_pass_amt		numeric(12,2)											,	
	remarks				varchar(2000)											,	
	notes     			varchar(500)											,	
	primary key (lbill_detl_ix)												,	
	foreign key lbd_master_fk (lbill_ix)	references min.tr_lbill (lbill_ix)	,	
	foreign key lbh_suit_step_fk (suit_step_ix)	references min.tr_suit_step (suit_step_ix)	
);

grant all on min.tr_lbill_detl to min_user		;	



//	Amortisation Schedule Details

drop table	min.tr_amor_sch ;

create table min.tr_amor_sch 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	amor_sch_ix			numeric(18,0)	not null								, 
	co_ix 				numeric(18,0)	not null								, 
	docno 				varchar(20)												,
	docdt 				date														,
	cust_detl 			varchar(500)											,
	fin_amt				numeric(12,2)											,	
	instl_amt			numeric(12,2)											,	
	instl_dt 			date														,
	no_of_instl			numeric(5,0)											,	
	interval_mnth		numeric(5,0)											,	
	irr_perc				numeric(12,6)											,	
	notes     			varchar(500)											,
	primary key (amor_sch_ix)													,	
	foreign key pdch_co_ix (co_ix)	references min.df_co (co_ix)	
);	

grant all on min.tr_amor_sch to min_user		;	


drop table	min.tr_amor_sch_detl	;

create table	min.tr_amor_sch_detl					
(	
	amor_sch_detl_ix	numeric(18,0)	not null								,	
	amor_sch_ix			numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	instl_no				numeric(5,0)											,	
	due_dt				date														,	
	no_of_days			numeric(5,0)											,	
	op_prnc 				numeric(12,2)											,           
	amt	 				numeric(12,2)											,           
	prnc_amt				numeric(12,2)											,           
	intt_amt				numeric(12,2)											,           
	clo_prnc 			numeric(12,2)											,           
	notes     			varchar(500)											,	
	inex_ty				varchar(1)												,	
	primary key (amor_sch_detl_ix)											,		
	foreign key asch_master_fk (amor_sch_ix)	references min.tr_amor_sch (amor_sch_ix)	
);

grant all on min.tr_amor_sch_detl to min_user		;	

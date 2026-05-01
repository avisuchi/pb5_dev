

//////HP Additional Tables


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



//----------------------------------------------------


// // //		H.P. : Tables For Legal Matters		// // //		 


//Legal Steps Type Info.

drop table	min.df_stepty ;

create table min.df_stepty 
(
	stepty_cd 			varchar(5)												,           
	stepty_title		varchar(50)												,           
	stepty_slno			numeric(5,0)											,	          
	primary key (stepty_cd)															
);	

grant all on min.df_stepty to min_user		;	


//Legal Action Taken Type Info.

drop table	min.df_actionty ;

create table min.df_actionty 
(
	actionty_cd			varchar(5)												,           
	actionty_title		varchar(50)												,           
	actionty_slno		numeric(5,0)											,	          
	primary key (actionty_cd)															
);	

grant all on min.df_actionty to min_user		;	


//Legal Steps Info.

drop table	min.df_step ;

create table min.df_step 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	step_ix 				numeric(18,0)	not null								,           
	step_cd 				varchar(20)												,           
	step_title			varchar(100)											,           
	step_slno			numeric(5,0)											,           
	stepty_cd 			varchar(5)												,  
	inex_ix 				numeric(18,0)											,           
	action_ix 			numeric(18,0)											,           
	notes     			varchar(500)											,
	primary key (step_ix)														,		
	foreign key step_inex_fk (inex_ix)	references min.df_inex (inex_ix)		,				
	foreign key step_action_fk (action_ix)	references min.df_action (action_ix)					
);	

grant all on min.df_step to min_user		;	


//Legal Actions Taken Info.

drop table	min.df_action ;

create table min.df_action
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	action_ix 			numeric(18,0)	not null								,           
	action_cd 			varchar(20)												,           
	action_title		varchar(100)											,           
	action_slno			numeric(5,0)											,           
	actionty_cd 		varchar(5)												,  
	notes     			varchar(500)											,
	primary key (action_ix)															
);	

grant all on min.df_action to min_user		;	


//Legal Person Info.

drop table	min.df_lper ;

create table min.df_lper
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	lper_ix 				numeric(18,0)	not null								,           
	lper_cd 				varchar(20)												,           
	lper_title			varchar(100)											,           
	lper_addr 			varchar(200)											,  
	notes     			varchar(500)											,
	primary key (lper_ix)															
);	

grant all on min.df_lper to min_user		;	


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
	compl_dt				date														,	
	cancel_yn			varchar(3)												,	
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


//Legal Bill Details 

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
	szur_lper_ix		numeric(18,0)											,           
	bill_amt				numeric(12,2)											,	
	pass_amt				numeric(12,2)											,	
	tds_amt				numeric(12,2)											,	
	pymnt_dt				date														,	
	chq_no   			varchar(20)												,	
	chq_dt				date														,	
	seizure_dt			date														,	
	doc_for				varchar(3)												,	
	remarks				varchar(2000)											,			
	notes     			varchar(500)											,	
	primary key (lbill_ix)														,	
	foreign key lbh_co_fk (co_ix)	references min.df_co (co_ix)		,				
	foreign key lbh_suit_fk (suit_ix)	references min.tr_suit (suit_ix)	,	
	foreign key lbh_szur_lper_fk (szur_lper_ix)	references min.df_lper (lper_ix)	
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



//----------------------------------------------------


//Post Dated Cheques Details

drop table	min.tr_pdc ;

create table min.tr_pdc 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	pdc_ix	 			numeric(18,0)	not null								,           
	co_ix 				numeric(18,0)	not null								,           
	agrmnt_ix			numeric(18,0)											,
	bank_title 			varchar(500)											,
	notes     			varchar(500)											,
	primary key (pdc_ix)															,		
	foreign key pdch_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key pdch_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	
);	

grant all on min.tr_pdc to min_user		;	


drop table	min.tr_pdc_detl	;

create table	min.tr_pdc_detl					
(	
	pdc_detl_ix			numeric(18,0)	not null								,	
	pdc_ix				numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	co_ix 				numeric(18,0)											,           
	agrmnt_ix			numeric(18,0)											,
	agrmnt_detl_ix		numeric(18,0)											,           
	chq_no     			varchar(20)												,	
	chq_dt				date														,	
	chq_amt 				numeric(12,2)											,           
	next_dep_dt			date														,	
	last_stop_dt		date														,	
	stop_reason			varchar(2000)											,			
	pdc_status			varchar(3)												,			
	last_dep_dt 		date														, 
	last_ret_dt 		date														, 
	bank_title 			varchar(500)											,
	notes     			varchar(500)											,	
	pdc_given_back		varchar(1)												,	
	primary key (pdc_detl_ix)													,		
	foreign key pdcd_master_fk (pdc_ix)	references min.tr_pdc (pdc_ix)				,			
	foreign key pdcd_co_ix (co_ix)	references min.df_co (co_ix)						,		
	foreign key pdcd_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,	
	foreign key pdcd_agrmnt_detl_ix (agrmnt_detl_ix)	references min.tr_agrmnt_detl (agrmnt_detl_ix)	
);

grant all on min.tr_pdc_detl to min_user		;	


//P.D.C. Posting ( Internally Generated ) 

drop table	min.ti_pdc_post ;

create table min.ti_pdc_post 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	pdc_post_ix	 		numeric(18,0)	not null								, 
	pdc_detl_ix	 		numeric(18,0)											, 
	co_ix 				numeric(18,0)											, 
	agrmnt_ix			numeric(18,0)											,	
	agrmnt_detl_ix		numeric(18,0)											,	
	fa_ix 				numeric(18,0)											, 
	pb_ix 				numeric(18,0)											, 
	post_dt 				date														, 
	post_status			numeric(5,0)											,  
	pdc_post_slno		numeric(5,0)											,  
	notes     			varchar(500)											,	
	prv_pdc_status		varchar(3)												,			
	last_dep_dt 		date														, 
	last_ret_dt 		date														, 
	primary key (pdc_post_ix)													,	
	foreign key pdcp_co_ix (co_ix)	references min.df_co (co_ix)	,		
	foreign key pdcp_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,	
	foreign key pdcp_pdc_detl_ix (pdc_detl_ix)	references min.tr_pdc_detl (pdc_detl_ix)	,	
	foreign key pdcp_agrmnt_detl_ix (agrmnt_detl_ix)	references min.tr_agrmnt_detl (agrmnt_detl_ix)	
);	

grant all on min.ti_pdc_post to min_user		;	



//----------------------------------------------------



//T.D.S. Certificate Details

drop table	min.tr_tds_certi		;

create table min.tr_tds_certi 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	tds_certi_ix		numeric(18,0)	not null								, 
	tds_certi_no		varchar(20)												,
	tds_certi_dt		date														,
	co_ix					numeric(18,0)											, 
	tds_circle			varchar(20)												, 
	tds_per_title		varchar(100)											, 
	tds_per_addr		varchar(200)											, 
	pymnt_nature		varchar(100)											, 
	prd_fr_date			date														,
	prd_to_date			date														,
	pymnt_date			date														,
	pymnt_amt			numeric(12,2)											, 
	tds_amt				numeric(12,2)											, 
	tds_rt				numeric(12,2)											, 
	depo_chal_no		varchar(20)												, 
	depo_chal_dt		date														,
	tds_bank				varchar(100)											,
	tds_type				varchar(3)												,
	fa_ix					numeric(18,0)											, 
	fd_ix					numeric(18,0)											, 
	pabl_ix				numeric(18,0)											, 
	deis_ix				numeric(18,0)											, 
	notes     			varchar(500)											,
	primary key (tds_certi_ix)													,
	foreign key tc_co_ix (co_ix)	references min.df_co (co_ix)		,		
);	

grant all on min.tr_tds_certi to min_user		;	



//----------------------------------------------------



//Temporary Table For HP Outstanding


drop table min.tmp_hp	;	

create table min.tmp_hp
(	session_id			numeric(18,0)	,
	co_ix					numeric(18,0)	,
	agrmnt_ix			numeric(18,0)	,
	agrmnt_detl_ix		numeric(18,0)	,
	inex_ix				numeric(18,0)	,
	trn_id				numeric(5,0)	,
	trn_dt				date				,	
	trn_amt				numeric(12,2)
);

grant all on min.tmp_hp to min_user	;



//----------------------------------------------------



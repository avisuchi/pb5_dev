//	//	20th Jul 2001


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

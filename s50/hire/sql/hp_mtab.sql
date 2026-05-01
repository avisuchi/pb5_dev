// //  Master Tables For New Hire Purchase System  // //

//	//	Latest Updation On : 20th Sep 2002


//Field Officer Info.

drop table	min.df_fldoff	;

create table	min.df_fldoff	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	fldoff_ix			numeric(18,0)	not null								,
 	fldoff_cd			varchar(20)												,
	fldoff_title		varchar(100)											,
	fldoff_addr			varchar(200)											,
	notes					varchar(500)											,	
	primary key	( fldoff_ix )													
);	

grant all on min.df_fldoff to min_user		;	


//Area Information

drop table	min.df_area	;

create table	min.df_area					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	area_ix				numeric(18,0)	not null								,
	area_cd				varchar(20)												,
	area_title			varchar(100)											,  
 	fldoff_ix			numeric(18,0)											,
	notes					varchar(500)											,
	primary key (area_ix)														,
	foreign key area_fldoff_fk (fldoff_ix)	references min.df_fldoff (fldoff_ix)			
);

grant all on min.df_area to min_user		;	


//Customer Type Information

drop table	min.df_cust_ty	;

create table	min.df_cust_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cust_ty_ix			numeric(18,0)	not null								,
	cust_ty_cd			varchar(20)												,
	cust_ty_title		varchar(100)											,  
	notes					varchar(500)											,
	primary key (cust_ty_ix)			
);

grant all on min.df_cust_ty to min_user		;	


//Vehicle Type Information

drop table	min.df_veh_ty	;

create table	min.df_veh_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ty_ix			numeric(18,0)	not null								,
	veh_ty_cd			varchar(20)		not null								,
	veh_ty_title		varchar(100)											,  
	veh_ty_group		varchar(200)											,  
	notes					varchar(500)											,
	primary key (veh_ty_ix)			
);

grant all on min.df_veh_ty to min_user		;	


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
	father_name			varchar(100)											,  
	resi_addr			varchar(200)											,
	resi_own_rented	varchar(10)												,
	offi_addr			varchar(200)											,
	fixed_asset			varchar(200)											,
	resi_phno			varchar(50)												,
	offi_phno			varchar(50)												,
	fax_no				varchar(50)												,
	area_ix				numeric(18,0)											,
	business				varchar(200)											,
	constitution		varchar(3)												, 
	estb_on				date														,
	banker_title		varchar(100)											,
	banker_addr			varchar(200)											,
	ac_nature			varchar(20)												,
	ac_no					varchar(20)												,
	credit_limit		numeric(12,2)											,
	cc_detail			varchar(200)											,
	cust_class			varchar(1)												,
	notes					varchar(500)											,
	primary key (cust_ix)														,
	foreign key cust_area_fk (area_ix)	references min.df_area (area_ix)			
);

grant all on min.df_cust to min_user		;	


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
	inex_type			varchar(1)												, 
	notes					varchar(500)											,
	primary key (inex_ix)			
);

grant all on min.df_inex to min_user		;	


//Transaction Type Information

drop table	min.df_trnty	;

create table	min.df_trnty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	trnty_ix				numeric(18,0)	not null								,
	trnty_cd				varchar(20)												,
	trnty_title			varchar(100)											,  
	trnty_type			varchar(1)												,								
	notes					varchar(500)											,
	primary key (trnty_ix)			
);

grant all on min.df_trnty to min_user		;	


//Transaction Type Templates Information

drop table	min.df_template	;

create table	min.df_template					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	template_ix			numeric(18,0)	not null								,
	template_cd			varchar(20)												,
	template_title		varchar(100)											,  
	stage					varchar(1)												,
	co_ix					numeric(18,0)											,
	trnty_ix				numeric(18,0)											,
	pb_ix					numeric(18,0)											,		
	rcv_dr_ac_ix		numeric(18,0)											,		
	rcv_cr_ac_ix		numeric(18,0)											,		
	pay_dr_ac_ix		numeric(18,0)											,		
	pay_cr_ac_ix		numeric(18,0)											,		
	prefix_yn			varchar(1)												,		
	prefix				varchar(20)												,
	notes					varchar(500)											,
	primary key (template_ix)			
);

grant all on min.df_template to min_user		;	


drop table	min.df_template_detl	;

create table	min.df_template_detl					
(	
	template_detl_ix	numeric(18,0)	not null								,
	template_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	list_slno			numeric(5,0)											,
	inex_ix				numeric(18,0)											,
	inex_ty				varchar(1)												, 
	inex_type			varchar(1)												, 
	rcvbl_paybl			varchar(1)												,
	dr_ac_ix				numeric(18,0)											,		
	cr_ac_ix				numeric(18,0)											,		
	pdc_cash				varchar(1)												,
	mis_yn				varchar(1)												,	
	fapost_yn			varchar(1)												,	
	notes					varchar(500)											,
	primary key (template_detl_ix)												,		
	foreign key td_master_fk (template_ix)	references min.df_template (template_ix)	,				
	foreign key td_inex_fk (inex_ix)	references min.df_inex (inex_ix)							
);

grant all on min.df_template_detl to min_user		;	


//Document Information

drop table	min.df_doc	;

create table	min.df_doc					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	doc_ix				numeric(18,0)	not null								,
	doc_cd				varchar(20)												,
	doc_title			varchar(500)											,  
	stage					varchar(1)												,
	slno					numeric(5,0)											,	
	template_ix			numeric(18,0)											,
	notes					varchar(500)											,
	primary key (doc_ix)															,			
	foreign key tdoc_master_fk (template_ix)	references min.df_template (template_ix)					
);

grant all on min.df_doc to min_user		;	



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

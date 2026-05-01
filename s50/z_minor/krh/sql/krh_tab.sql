// //  Kesoram Rayon : Tables For Cash/Bank/TT Tracking  // //


//Party Info.

drop table	min.df_party	;

create table	min.df_party	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	party_ix			numeric(18,0)	not null									,
	party_cd			varchar(15)													,
	party_title		varchar(100)	not null									,
	party_addr		varchar(200)												,
	notes				varchar(500)												,
	primary key	(party_ix)		
);
 
grant all on	min.df_party	to	 min_user	;



//Employee Info.

drop table	min.df_emp	;

create table	min.df_emp	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	emp_ix			numeric(18,0)	not null									,
	emp_cd			varchar(15)													,
	emp_title		varchar(100)	not null									,
	emp_addr			varchar(200)												,
	notes				varchar(500)												,
	primary key	(emp_ix)		
);
 
grant all on	min.df_emp	to	 min_user	;



//City Info.

drop table	min.df_city	;

create table	min.df_city	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	city_ix			numeric(18,0)	not null									,
	city_cd			varchar(15)													,
	city_title		varchar(100)	not null									,
	notes				varchar(500)												,
	primary key	(city_ix)		
);
 
grant all on	min.df_city	to	 min_user	;

drop table min.df_acsl_gr ;

create table min.df_acsl_gr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	acsl_gr_ix			numeric(18,0)	not null								,
	acsl_gr_cd			varchar(15)												,
	acsl_gr_title		varchar(50)		not null								,
	acsl_gr_type		char(10)                      					,
	print_pos			numeric(8,4)											,
	ac_categ_ix			numeric(18,0)  										,
	notes					varchar(500)                  					,
	primary key (acsl_gr_ix)
);

grant all on min.df_acsl_gr to min_user ;

create unique index acsl_gr_cd 
	on min.df_acsl_gr (acsl_gr_cd asc)	;

create unique index acsl_gr_title 
	on min.df_acsl_gr (acsl_gr_title asc)	;


//Account Info.

drop table	min.df_ac	;

create table	min.df_ac	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	ac_ix				numeric(18,0)	not null									,
	ac_cd				varchar(15)													,
	ac_title			varchar(100)	not null									,
	ac_addr			varchar(200)												,
	ac_type			char(10)														,
	notes				varchar(500)												,
	acsl_gr_ix		numeric(18,0)												,
	primary key	(ac_ix)															,
	foreign key acsl_gr (acsl_gr_ix)	references min.df_acsl_gr (acsl_gr_ix)	
);
 
grant all on	min.df_ac	to	 min_user	;


drop table	min.df_ac_detl	;

create table	min.df_ac_detl	
(	
	ac_detl_ix		numeric(18,0)	not null									,
	ac_ix				numeric(18,0)	not null									,
	slno				numeric(5,0)												,
	city_ix			numeric(18,0)												,
	cr_days			numeric(5,0)												,
	primary key	(ac_detl_ix)													,	
	foreign key acd_master_fk (ac_ix)	references min.df_ac (ac_ix)	,			
	foreign key acd_city_fk (city_ix)	references min.df_city (city_ix)					
);
 
grant all on	min.df_ac_detl	to	 min_user	;



//Requisition Details

drop table	min.tr_req	;

create table	min.tr_req	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	req_ix			numeric(18,0)	not null									,
	docno				varchar(20)													,
	docdt				date															,
	co_ix				numeric(18,0)												,
	acyear_ix		numeric(18,0)												,
	party_ix			numeric(18,0)												,
	amt				numeric(12,2)												,
	our_ref			varchar(500)												,
	your_ref			varchar(500)												,
	amt_type			varchar(500)												,
	narr				varchar(500)												,
	req_emp_ix		numeric(18,0)												,
	auth_emp_ix		numeric(18,0)												,
	canc_yn			varchar(3)													,
	canc_reason		varchar(500)												,
	notes				varchar(500)												,
	party_title		varchar(100)													,
	party_addr		varchar(200)												,
	primary key	(req_ix)															,	
	foreign key req_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key req_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key req_party_fk (party_ix)	references min.df_party (party_ix)		,	
	foreign key req_remp_fk (req_emp_ix)	references min.df_emp (emp_ix)		,	
	foreign key req_aemp_fk (auth_emp_ix)	references min.df_emp (emp_ix)			
);
 
grant all on	min.tr_req	to	 min_user	;



//Cheque/T.T. Details

drop table	min.tr_chq	;

create table	min.tr_chq	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	chq_ix			numeric(18,0)	not null									,
	doc_ty			varchar(3)													,
	docno				varchar(20)													,
	docdt				date															,
	chq_no			varchar(20)													,
	chq_dt			date															,
	co_ix				numeric(18,0)												,
	acyear_ix		numeric(18,0)												,
	party_ix			numeric(18,0)												,
	amt				numeric(12,2)												,
	drcr				varchar(3)													,
	bank_ac_ix		numeric(18,0)												,
	fr_city_ix		numeric(18,0)												,
	req_ix			numeric(18,0)												,
	record_dt		date															,
	narr				varchar(500)												,
	notes				varchar(500)												,
	party_title		varchar(100)												,
	party_addr		varchar(200)												,
	for_br_ho		varchar(10)													,
	dely_yn			varchar(1)													,	
	dely_to_emp_ix	numeric(18,0)												,		
	primary key	(chq_ix)															,
	foreign key chq_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key chq_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key chq_party_fk (party_ix)	references min.df_party (party_ix)		,	
	foreign key chq_bkac_fk (bank_ac_ix)	references min.df_ac (ac_ix)			,	
	foreign key chq_frcity_fk (fr_city_ix)	references min.df_city (city_ix)		,		
	foreign key chq_req_fk (req_ix)	references min.tr_req (req_ix)					
);
 
grant all on	min.tr_chq	to	 min_user	;



//Petty Cash Details

drop table	min.tr_petty	;

create table	min.tr_petty	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	petty_ix			numeric(18,0)	not null									,
	docno				varchar(20)													,
	docdt				date															,
	co_ix				numeric(18,0)												,
	acyear_ix		numeric(18,0)												,
	cash_ac_ix		numeric(18,0)												,
	notes				varchar(500)												,
	primary key	(petty_ix)														,
	foreign key pt_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key pt_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key pt_chac_fk (cash_ac_ix)	references min.df_ac (ac_ix)				
);
 
grant all on	min.tr_petty	to	 min_user	;


drop table	min.tr_petty_detl	;

create table	min.tr_petty_detl	
(	
	petty_detl_ix	numeric(18,0)	not null									,
	petty_ix			numeric(18,0)	not null									,
	slno				numeric(5,0)												,
	ac_ix				numeric(18,0)												,
	amt				numeric(12,2)												,
	drcr				varchar(3)													,
	emp_ix			numeric(18,0)												,
	narr				varchar(500)												,
	cq_no				varchar(20)													,
	cq_dt				date															,
	primary key	(petty_detl_ix)												,	
	foreign key ptd_master_fk (petty_ix)	references min.tr_petty (petty_ix)	,	
	foreign key ptd_ac_fk (ac_ix)	references min.df_ac (ac_ix)						,	
	foreign key ptd_emp_fk (emp_ix)	references min.df_emp (emp_ix)				
);
 
grant all on	min.tr_petty_detl	to	 min_user	;



//===============

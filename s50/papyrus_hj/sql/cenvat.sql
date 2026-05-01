// //  Tables For Cenvat Register System   // //


alter table	min.df_pmparty	
modify		pmparty_type	varchar(50)			
;

alter table	min.tr_inchal_st			
add	
(	
	cenvat_ix	numeric(18,0)		
);

//Cenvat Document Type Information

drop table	min.df_doc	;

create table 	min.df_doc		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	doc_ix				numeric(18,0)	not null								,
 	doc_cd				varchar(20)												,
 	doc_title			varchar(100)											,
 	doc_categ			varchar(50)												,
	doc_for_reel		varchar(1)												,		
 	notes					varchar(200)											,
	primary key (doc_ix)		
);

grant all on min.df_doc to min_user		;	


//Cenvat Details

drop table	min.tr_cenvat	;

create table 	min.tr_cenvat		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	cenvat_ix			numeric(18,0)	not null								,
 	co_ix					numeric(18,0)											,
	slno					numeric(5,0)											,
	acyear_ix			numeric(18,0)											,
 	doc_ix				numeric(18,0)											,
	docno					varchar(50)												,	
	docdt					date														,
 	pmparty_ix			numeric(18,0)											,
	recvd_dt				date														,
 	tot_value			numeric(12,2)											,
 	cenvat_taken		numeric(12,2)											,
 	cenvat_tobe_taken	numeric(12,2)											,
 	dr_amt				numeric(12,2)											,
 	aed_amt				numeric(12,2)											,
 	other_amt			numeric(12,2)											,
 	item_cd				varchar(20)												,
 	item_title			varchar(100)											,
 	chapter_no			varchar(50)												,
 	item_qnty			numeric(12,4)											,
 	item_uom				varchar(20)												,
 	sir_no				varchar(20)												,
	full_duty			numeric(12,2)											,
	remarks				varchar(2000)											,
	primary key (cenvat_ix)														,	
	foreign key cv_co_fk (co_ix)	references min.df_co (co_ix)		,		
	foreign key cv_acyear_fk (acyear_ix)	references min.df_acyear (acyear_ix)		,		
	foreign key cv_doc_fk (doc_ix)	references min.df_doc (doc_ix)		,			
	foreign key cv_pmparty_fk (pmparty_ix)	references min.df_pmparty (pmparty_ix)		
);

grant all on min.tr_cenvat to min_user		;		


//Opening Balance For CENVAT		

drop table	min.tr_cenvat_opbal	;

create table 	min.tr_cenvat_opbal		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	opbal_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	acyear_ix			numeric(18,0)											,
 	doc_categ			varchar(50)												,
	opbal_amt			numeric(12,2)											,	
 	notes					varchar(200)											,
	primary key (opbal_ix)														,		
	foreign key ob_co_fk (co_ix)	references min.df_co (co_ix)		,		
	foreign key ob_acyear_fk (acyear_ix)	references min.df_acyear (acyear_ix)				
);

grant all on min.tr_cenvat_opbal to min_user		;	

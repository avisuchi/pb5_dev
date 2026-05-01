// //  Master Tables For New Hire Purchase System  // //

//drop table	min.df_acsl_gr	;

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


//Account Head Info.

//drop table	min.df_ac	;

create table min.df_ac
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	ac_ix					numeric(18,0)	not null								,
	"ac_cd" 			varchar(15) NULL,
	"ac_title"      		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"phone" 			varchar(50) NULL,
	"fax"   			varchar(50) NULL,
	"itax"  			varchar(50) NULL,
	"stax"  			varchar(200) NULL,
	"ac_type"       		char(10) NULL,
	"acsl_gr_ix"    		numeric(18,0) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"print_pos"     		numeric(8,4) NULL,
	"notes" 			varchar(500) NULL,	
	primary key (ac_ix)															,
	foreign key acsl_gr_ix (acsl_gr_ix)	references min.df_acsl_gr (acsl_gr_ix)	
);

grant all on min.df_ac to min_user ;

//Area Information

//drop table	min.df_area	;

create table	min.df_area					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	area_ix				numeric(18,0)	not null								,
	area_cd				varchar(20)												,
	area_title			varchar(100)											,  
	notes					varchar(500)											,
	primary key (area_ix)			
);

grant all on min.df_area to min_user		;	


//Customer Type Information

//drop table	min.df_cust_ty	;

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

//drop table	min.df_veh_ty	;

create table	min.df_veh_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ty_ix			numeric(18,0)	not null								,
	veh_ty_cd			varchar(20)		not null								,
	veh_ty_title		varchar(100)											,  
	notes					varchar(500)											,
	primary key (veh_ty_ix)			
);

grant all on min.df_veh_ty to min_user		;	


//Customer Information

//drop table	min.df_cust	;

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

//drop table	min.df_inex	;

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

//drop table	min.df_trnty	;

create table	min.df_trnty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	trnty_ix				numeric(18,0)	not null								,
	trnty_cd				varchar(20)												,
	trnty_title			varchar(100)											,  
	notes					varchar(500)											,
	primary key (trnty_ix)			
);

grant all on min.df_trnty to min_user		;	


//Transaction Type Templates Information

//drop table	min.df_template	;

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


//drop table	min.df_template_detl	;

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

//drop table	min.df_doc	;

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


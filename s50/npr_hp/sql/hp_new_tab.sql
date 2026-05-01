////Tables For New Hire Purchase System////


drop table	min.df_area	;

create table	min.df_area					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	area_ix				numeric(18,0)	not null								,
	area_cd				varchar(20)		not null								,
	area_title			varchar(100)											,  
	notes					varchar(200)											,
	primary key (area_ix)			
);

grant all on min.df_area to min_user		;	


drop table	min.df_veh_ty	;

create table	min.df_veh_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ty_ix			numeric(18,0)	not null								,
	veh_ty_cd			varchar(20)		not null								,
	veh_ty_title		varchar(100)											,  
	notes					varchar(200)											,
	primary key (veh_ty_ix)			
);

grant all on min.df_veh_ty to min_user		;	


drop table	min.df_doc	;

create table	min.df_doc					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	doc_ix				numeric(18,0)	not null								,
	doc_cd				varchar(20)												,
	doc_title			varchar(100)											,  
	notes					varchar(200)											,
	primary key (doc_ix)			
);

grant all on min.df_doc to min_user		;	


drop table	min.tr_prop	;

create table	min.tr_prop					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	prop_ix				numeric(18,0)	not null								,
	prop_no				varchar(20)												,
	prop_dt				date														,  
	itrod_title			varchar(100)											,
	itrod_addr			varchar(200)											,
	hirer1_title		varchar(100)											,
	hirer1_addr			varchar(200)											,
	hirer2_title		varchar(100)											,
	hirer2_addr			varchar(200)											,
	grnt1_title			varchar(100)											,
	grnt1_addr			varchar(200)											,
	grnt2_title			varchar(100)											,
	grnt2_addr			varchar(200)											,
	delr_title			varchar(100)											,
	delr_addr			varchar(200)											,
	

	notes					varchar(200)											,
	primary key (prop_ix)			
);

grant all on min.tr_prop to min_user		;	


drop table	min.tr_prop_doc	;

create table	min.tr_prop_doc					
(	
	prop_doc_ix			numeric(18,0)	not null								,
	prop_ix				numeric(18,0)											,
	slno					numeric(5,0)											,
	doc_title			varchar(100)											,  
	notes					varchar(200)											,
	primary key (prop_doc_ix)			
);

grant all on min.tr_prop_doc to min_user		;	






drop table	min.df_cust	;

create table	min.df_cust					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cust_ix				numeric(18,0)	not null								,
	cust_cd				varchar(20)		not null								,
	cust_title			varchar(100)											,  
	resi_addr			varchar(200)											,
	offi_addr			varchar(200)											,
	area_ix				numeric(18,0)											,
	notes					varchar(200)											,
	primary key (cust_ix)			
);

grant all on min.df_cust to min_user		;	


drop table	min.df_dealer	;

create table	min.df_dealer					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	dealer_ix			numeric(18,0)	not null								,
	dealer_cd			varchar(20)		not null								,
	dealer_title		varchar(100)											,  
	offi_addr			varchar(200)											,
	notes					varchar(200)											,
	primary key (dealer_ix)			
);

grant all on min.df_dealer to min_user		;	

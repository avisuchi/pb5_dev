//drop table min.tr_gnb_rjob_gp
//;
//drop table min.tr_gnb_rjob_qc
//;
//drop table min.tr_gnb_rjob_work
//;
//drop table min.tr_gnb_rjob_req
//;
//drop table min.tr_gnb_rjob_allot
//;
//drop table min.tr_gnb_rjob_labr
//;
//drop table min.tr_gnb_rjob_anly
//;
//drop table min.df_gnb_canc_reason
//;
//drop table min.df_gnb_req_stat
//;
//drop table min.df_gnb_srv_due
//;



create table min.df_gnb_srv_due
(min_uid    	varchar(50)        default current user,   
min_udt    		date          default current date,
min_mid    		varchar(50),
min_stat  		varchar(50),
srv_due_ix 		numeric (18,0) primary key,
model_ix 		numeric (18,0) not null 
										references min.df_gnb_model( model_ix ),
jobtype_ix 		numeric (18,0) 
										references min.df_gnb_jobtype( jobtype_ix ),
kms 				numeric(10,0) ,
months 			numeric(10,2) ,
notes 			varchar(500)  
)
;
CREATE UNIQUE INDEX mj_i1 ON min.df_gnb_srv_due   (model_ix,jobtype_ix )
;
grant all on min.df_gnb_srv_due to min_user
;

create table min.df_gnb_req_stat
( min_uid    	varchar(50)		default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  req_stat_ix  numeric(18,0)  primary key,
  req_stat_cd  char(10)      	unique,
  req_stat_title 		varchar(50),
  is_canc				char(1),
  stat_type				char(1),
  notes					varchar(250)
)	
;
grant all on min.df_gnb_req_stat to min_user
;

create table min.df_gnb_canc_reason
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  canc_reason_ix  numeric(18,0) primary key,
  canc_reason_cd  char(10)      unique,
  canc_reason_title 		varchar(50),
  is_canc				char(1),
  canc_type				char(1),
  notes					varchar(250)
)	
;
grant all on min.df_gnb_canc_reason to min_user
;


create table min.tr_gnb_rjob_anly
( 	rjob_ix			numeric(18,0) 	not null 											 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_anly_ix	numeric(18,0) 	primary key,
  	slno				numeric(18,0), 
	anly_dtm			datetime,				
	mech_ix			numeric(18,0)					
						references min.df_gnb_mech( mech_ix ),
	due_dtm			datetime,
	notes				varchar(500)
)
;


create table min.tr_gnb_rjob_labr
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_labr_ix	numeric(18,0) 	primary key,
  	slno									numeric(18,0), 
	rjob_anly_ix	numeric(18,0) 	not null 
											references min.tr_gnb_rjob_anly( rjob_anly_ix ),  
	labr_ix			numeric(18,0)	references min.df_gnb_labr( labr_ix ),
	rot_hrs			numeric(12,2),
	notes									varchar(500)
)
;


create table min.tr_gnb_rjob_allot
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_allot_ix	numeric(18,0) 	primary key,
  	slno									numeric(18,0), 
	rjob_labr_ix	numeric(18,0) 	not null 
											references min.tr_gnb_rjob_labr( rjob_labr_ix ),  
	mech_ix			numeric(18,0)	references min.df_gnb_mech( mech_ix ),
	role_ix			numeric(18,0)	references min.df_gnb_role( role_ix ),
	allot_dtm		datetime,
	estm_hrs			numeric(7,2),		
   eff_factor		numeric(7,2),
	notes				varchar(500)
)
;


create table min.tr_gnb_rjob_req
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_req_ix	numeric(18,0) 		primary key,
  	slno			numeric(18,0),
	req_slno		numeric(5,0),
	item_ix		numeric(18,0)		references min.df_item( item_ix ),
	req_dtm		datetime,
	qnty			numeric(10,4),		
	is_canc		char(1),
	notes			varchar(500),
	mech_ix		numeric(18,0)		references min.df_gnb_mech( mech_ix ),
	req_msg		varchar(500),
	req_stat		varchar(10)
)
;



create table min.tr_gnb_rjob_work
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_work_ix	numeric(18,0) 	primary key,
  	slno									numeric(18,0), 
	rjob_labr_ix	numeric(18,0) 	references min.tr_gnb_rjob_labr( rjob_labr_ix ),  
	mech_ix			numeric(18,0)	references min.df_gnb_mech( mech_ix ),
	role_ix			numeric(18,0)	references min.df_gnb_role( role_ix ),
	work_dt			date,
	from_dtm			datetime,
	to_dtm			datetime,
	hrs				numeric(7,2),		
  	eff_factor		numeric(7,2),
	stat				varchar(10),
	heldup_for	   varchar(50),		
	notes				varchar(500)
)
;

create table min.tr_gnb_rjob_qc
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_qc_ix	numeric(18,0) 		primary key,
  	slno			numeric(18,0),
	mech_ix		numeric(18,0)		references min.df_gnb_mech( mech_ix ),
	fault_mech_ix	numeric(18,0)
											references min.df_gnb_mech( mech_ix ),
	fault_rjob_labr_ix	numeric(18,0)
											references min.tr_gnb_rjob_labr( rjob_labr_ix ),
	qc_dtm		datetime,
	stat			varchar(10),	
	ok_unique 	numeric(12,0),
	notes			varchar(500)
)
;

create table min.tr_gnb_rjob_gp
( 	rjob_ix			numeric(18,0) 	not null 
											references min.df_gnb_rjob( rjob_ix ),  
  	rjob_gp_ix	numeric(18,0) 		primary key,
  	slno			numeric(18,0),
	mech_ix		numeric(18,0)		references min.df_gnb_mech( mech_ix ),
	gp_dtm		datetime,
	stat			varchar(10),	
	gp_no 		varchar(15),
	notes			varchar(500)
)
;
create unique index tr_gnb_rjob_gp_I1 on min.tr_gnb_rjob_gp( rjob_ix )
;



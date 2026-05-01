//drop table df_gnb_modl_labr_rt
//;
//drop table df_gnb_mjrclm
//;
//drop table tr_gnb_rjob_gp
//;
//drop table tr_gnb_rjob_qc
//;
//drop table tr_gnb_rjob_work
//;
//drop table tr_gnb_rjob_req
//;
//drop table tr_gnb_rjob_allot
//;
//drop table tr_gnb_rjob_labr
//;
//drop table tr_gnb_rjob_anly
//;
//drop table df_gnb_mech
//;
//drop table df_gnb_canc_reason
//;
//drop table df_gnb_req_stat
//;
//drop table min.df_gnb_srv_due
//;
//drop table df_gnb_role
//;



create table df_gnb_role
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  role_ix  		number(18,0)  	constraint df_gnb_role_PK primary key,
  role_cd  		char(10)      	constraint df_gnb_role_cd_upper_case 
                           	check( role_cd = upper( role_cd ) )
										constraint df_gnb_role_U1 unique,
  role_title 	varchar2(50),
  role_type		varchar2(10),
  eff_factor	number(7,2),
  notes			varchar2(250)
)	
;
grant all on df_gnb_role to min_user
;

create table min.df_gnb_srv_due
(min_uid    		number        default UID,   
min_udt    		date          default SYSDATE,
min_mid    		varchar2(50),
min_stat  			varchar2(50),
srv_due_ix 		number (18,0) constraint df_srv_due_PK primary key,
model_ix 			number (18,0) not null constraint df_gnb_srv_f1
			references df_gnb_model( model_ix ),
jobtype_ix 		number (18,0) constraint df_gnb_srv_f2
			references df_gnb_jobtype( jobtype_ix ),
kms number(10,0) ,
months number(10,2) ,
notes varchar2(500)  
)
;
CREATE UNIQUE INDEX mj_i1 ON min.df_gnb_srv_due   (model_ix,jobtype_ix )
;
grant all on min.df_gnb_srv_due to min_user
;

create table df_gnb_req_stat
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  req_stat_ix  number(18,0)  	constraint df_gnb_req_stat_PK primary key,
  req_stat_cd  char(10)      	constraint df_gnb_req_stat_cd_upcase 
                           	check( req_stat_cd = upper( req_stat_cd ) )
										constraint df_gnb_req_stat_U1 unique,
  req_stat_title 		varchar2(50),
  is_canc				char(1),
  stat_type				char(1),
  notes					varchar2(250)
)	
;
grant all on df_gnb_req_stat to min_user
;

create table df_gnb_canc_reason
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  canc_reason_ix  number(18,0)  	constraint df_gnb_canc_reason_PK primary key,
  canc_reason_cd  char(10)      	constraint df_gnb_canc_reason_cd_upcase 
                           	check( canc_reason_cd = upper( canc_reason_cd ) )
										constraint df_gnb_canc_reason_U1 unique,
  canc_reason_title 		varchar2(50),
  is_canc				char(1),
  canc_type				char(1),
  notes					varchar2(250)
)	
;
grant all on df_gnb_canc_reason to min_user
;

create table df_gnb_mech
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  mech_ix  		number(18,0)  	constraint df_gnb_mech_PK primary key,
  mech_cd  		char(10)      	constraint df_gnb_mech_cd_upper_case 
                           	check( mech_cd = upper( mech_cd ) )
										constraint df_gnb_mech_U1 unique,
  mech_title 	varchar2(50),
  role_ix		number(18,0)	constraint df_gnb_mech_F1 
										references df_gnb_role( role_ix ),
  notes			varchar2(250),
  emp_ix			number(18,0) 	constraint df_gnb_mech_F2
										references df_gnb_py_emp( emp_ix )
)	
;
grant all on df_gnb_mech to min_user
;

create table tr_gnb_rjob_anly
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_anly_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_anly_ix	number(18,0) 	constraint tr_gnb_rjob_anly_PK primary key,
  	slno									number(18,0), 

	anly_dtm								date,				
	mech_ix								constraint tr_gnb_rjob_anly_F2 
											references df_gnb_mech( mech_ix ),
	due_dtm								date,
	notes									varchar2(500)
)
;

create index tr_gnb_rjob_anly_I1 on tr_gnb_rjob_anly( rjob_ix )
;

create table tr_gnb_rjob_labr
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_labr_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_labr_ix	number(18,0) 	constraint tr_gnb_rjob_labr_PK primary key,
  	slno									number(18,0), 

	rjob_anly_ix	number(18,0) 	not null 
											constraint tr_gnb_rjob_labr_F2 
											references tr_gnb_rjob_anly( rjob_anly_ix ),  
	labr_ix								constraint tr_gnb_rjob_labr_F3 
											references df_gnb_labr( labr_ix ),
	notes									varchar2(500)
)
;

create index tr_gnb_rjob_labr_I1 on tr_gnb_rjob_labr( rjob_ix )
;
create index tr_gnb_rjob_labr_I2 on tr_gnb_rjob_labr( rjob_anly_ix )
;

create table tr_gnb_rjob_allot
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_allot_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_allot_ix	number(18,0) 	constraint tr_gnb_rjob_allot_PK primary key,
  	slno									number(18,0), 

	rjob_labr_ix	number(18,0) 	not null 
											constraint tr_gnb_rjob_allot_F2 
											references tr_gnb_rjob_labr( rjob_labr_ix ),  
	mech_ix								constraint tr_gnb_rjob_allot_F3 
											references df_gnb_mech( mech_ix ),
	role_ix								constraint tr_gnb_rjob_allot_F4 
											references df_gnb_role( role_ix ),
	allot_dtm		date,
	estm_hrs			number(7,2),		
   eff_factor		number(7,2),
	notes									varchar2(500)
)
;
create index tr_gnb_rjob_allot_I1 on tr_gnb_rjob_allot( rjob_ix )
;
create index tr_gnb_rjob_allot_I2 on tr_gnb_rjob_allot( rjob_labr_ix )
;


create table tr_gnb_rjob_req
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_req_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_req_ix	number(18,0) 		constraint tr_gnb_rjob_req_PK primary key,
  	slno									number(18,0), 

	item_ix								constraint tr_gnb_rjob_req_F2 
											references df_item( item_ix ),
	req_dtm								date,
	qnty									number(10,4),		
	is_canc								char(1),
	notes									varchar2(500),
	mech_ix								constraint tr_gnb_rjob_req_F3 
											references df_gnb_mech( mech_ix ),
	req_msg								varchar2(500),
	req_stat								varchar2(10)
)
;
create index tr_gnb_rjob_req_I1 on tr_gnb_rjob_req( rjob_ix )
;
create index tr_gnb_rjob_req_I2 on tr_gnb_rjob_req( item_ix )
;


create table tr_gnb_rjob_work
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_work_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_work_ix	number(18,0) 	constraint tr_gnb_rjob_work_PK primary key,
  	slno									number(18,0), 

	rjob_labr_ix	number(18,0) 	constraint tr_gnb_rjob_work_F2 
											references tr_gnb_rjob_labr( rjob_labr_ix ),  
	mech_ix								constraint tr_gnb_rjob_work_F3 
											references df_gnb_mech( mech_ix ),
	role_ix								constraint tr_gnb_rjob_work_F4 
											references df_gnb_role( role_ix ),
	work_dt			date,
	from_dtm			date,
	to_dtm			date,
	hrs				number(7,2),		
  	eff_factor		number(7,2),
	stat				varchar2(10),		
	notes				varchar2(500)
)
;
create index tr_gnb_rjob_work_I1 on tr_gnb_rjob_work( rjob_ix )
;
create index tr_gnb_rjob_work_I2 on tr_gnb_rjob_work( rjob_labr_ix )
;

create table tr_gnb_rjob_qc
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_qc_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_qc_ix		number(18,0) 	constraint tr_gnb_rjob_qc_PK primary key,
  	slno									number(18,0), 

	mech_ix								constraint tr_gnb_rjob_qc_F2 
											references df_gnb_mech( mech_ix ),
	fault_mech_ix						number(18,0)
											constraint tr_gnb_rjob_qc_F3
											references df_gnb_mech( mech_ix ),
	fault_rjob_labr_ix				number(18,0)
											constraint tr_gnb_rjob_qc_F4
											references tr_gnb_rjob_labr( rjob_labr_ix ),
	qc_dtm			date,
	stat				varchar2(10),	
	ok_unique 			number(12,0),
	notes				varchar2(500)
)
;
create index tr_gnb_rjob_qc_I1 on tr_gnb_rjob_qc( rjob_ix )
;
 

create table tr_gnb_rjob_gp
( 	rjob_ix			number(18,0) 	not null 
											constraint tr_gnb_rjob_gp_F1 
											references df_gnb_rjob( rjob_ix ),  
  	rjob_gp_ix	number(18,0) 		constraint tr_gnb_rjob_gp_PK primary key,
  	slno									number(18,0), 

	mech_ix								constraint tr_gnb_rjob_gp_F2 
											references df_gnb_mech( mech_ix ),
	gp_dtm			date,
	stat				varchar2(10),	
	gp_no 				varchar2(15),
	notes				varchar2(500)
)
;
create unique index tr_gnb_rjob_gp_I1 on tr_gnb_rjob_gp( rjob_ix )
;

//table has been create fro multiple entries of aggregates in Job Entry.

create table tr_gnb_rjob_aggr_spec
( 	rjob_ix				number(18,0) 			not null 
														constraint tr_gnb_rjob_aggr_spec_F1 
														references df_gnb_rjob( rjob_ix ),  
  	rjob_aggr_spec_ix	number(18,0) 			constraint tr_gnb_rjob_aggr_spec_PK primary key,
  	aggr_spec										varchar2(2000), 

	
	unit_slno										varchar2(50),
	slno												number(18,0)
)
;

create index tr_gnb_rjob_aggr_spec_I1 on tr_gnb_rjob_aggr_spec( rjob_ix );

//to note : here service type actually refers to the bill jobtype
create table df_gnb_mjrclm
( min_uid	number	default UID,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  mjrclm_ix	number(18,0) constraint df_gnb_mjrclm_PK primary key,
  srv_type	varchar2(30), 
  mjrclm_amt number(12,2),
  spares_amt number(12,2),
  job_type   varchar2(15),
  from_dt	date
  )  	
;

grant all on df_gnb_mjrclm to min_user
;

create table df_gnb_modl_labr_rt
(min_uid	number	default UID,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  modl_labr_rt_ix number(18,0) constraint df_gnb_modl_labr_rt_PK primary key,
  model_ix number(18,0) ,
  labr_ix number(18,0),
  amt number(12,2),
  rate_type varchar2(30),
  from_dt date
);

grant all on df_gnb_modl_labr_rt to min_user
;



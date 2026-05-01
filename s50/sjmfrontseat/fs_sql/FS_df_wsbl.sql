//drop table min.df_gnb_rjob
//;
//drop table min.df_gnb_cont
//;
//drop table min.df_gnb_labr_hrs
//;
//drop table min.df_gnb_labr
//;
//drop table min.df_gnb_chas
//;
//drop table min.df_gnb_model
//;
//drop table min.df_gnb_modelgrp
//;
//drop table min.df_gnb_key_cust
//;
//drop table min.df_gnb_mf
//;
//drop table min.df_gnb_jobtype
//;
//drop table min.df_gnb_custtype
//;
//drop table min.df_gnb_vehitype
//;
//drop table min.df_gnb_role
//;
//drop table min.df_gnb_mech
//;
//
create table min.df_gnb_role
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  role_ix  		numeric(18,0)  	 primary key,
  role_cd  		char(10)      		 unique,
  role_title 	varchar(50),
  role_type		varchar(10),
  eff_factor	numeric(7,2),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_role to min_user
;

create table min.df_gnb_mech
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  mech_ix  		numeric(18,0)  	 primary key,
  mech_cd  		char(10)      	 unique,
  mech_title 	varchar(50),
  role_ix		numeric(18,0)	 
										references min.df_gnb_role( role_ix ),
  notes			varchar(250),
  emp_ix			numeric(18,0) 	
)	
;
grant all on min.df_gnb_mech to min_user
;
create table min.df_gnb_key_cust
( min_uid    	varchar(50) 	default current user,
  min_udt    	date         	default current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  key_cust_ix   	numeric(18,0)  	 primary key,
  key_cust_cd varchar(50),
  key_cust_title varchar(250),
  dt_of_brth 		date,
  dt_of_anv 		date,
  spouse_brth_dt	date,
  address			varchar(500),
  area_ix			numeric(18,0) references min.df_gnb_area(area_ix),
  application		varchar(50),
  mark_seg			varchar(250)
)
;
grant all on min.df_gnb_key_cust to min_user 
;

create table min.df_gnb_modelgrp
( min_uid    	varchar(50) 	default current user,
  min_udt    	date         default     current date          	,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  modelgrp_ix  numeric(18,0)  	 primary key,
  modelgrp_cd  char(10)      		 unique,
  modelgrp_title 	varchar(50),
  modelgrp_type	varchar(10),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_modelgrp to min_user
;

create table min.df_gnb_mf
( min_uid	varchar(50)        default current user,
  min_udt   date          		DEFAULT current date,
  min_mid   varchar(50),
  min_stat  varchar(50),
  notes     varchar(500),
  mf_ix	   numeric(18,0)  primary key,
  mf_cd  	char(15)      ,
  mf_title	varchar(50) not null,
  is_principal   	char(1) not null check( is_principal in ('Y','N')),
  sppu_lpur_ac_ix	numeric(18,0)   
                                references min.df_ac( ac_ix ),
  spbl_ac_ix_c		numeric(18,0)  
                                references min.df_ac( ac_ix	),
  spbl_ac_ix_d		numeric(18,0)  
                                references min.df_ac( ac_ix),
  spbl_ac_ix_g		numeric(18,0)  
                                references min.df_ac( ac_ix	 ),
  vhbl_fa_post_id_purc		varchar(50),
  vhbl_fa_post_id_sale		varchar(50),
  vhbl_ac_ix_purc numeric(18,0) 	
											references min.df_ac( ac_ix)
)
;
grant all on min.df_gnb_mf to min_user
;

create table min.df_gnb_model
( min_uid    	varchar(50)  default current user,
  min_udt    date    default    current date          ,
  min_mid    varchar(50),
  min_stat   varchar(50),
  model_ix    numeric(18,0)   primary key,
  model_cd    char(15)        unique,
  model_title varchar(50)  not null unique,
  mf_ix       numeric(18,0)  not null 
                            references min.df_gnb_mf( mf_ix ),
  veh_type	  char(10),
  fs_km1		  numeric(18),
  fs_km2      numeric(18),
  description varchar(500),
  modelgrp_ix		numeric(18,0)	
										   references min.df_gnb_modelgrp( modelgrp_ix ),
  bodybuild_prd numeric(8,2)
)	
;
grant all on min.df_gnb_model to min_user
;

create table min.df_gnb_chas
( min_uid    	varchar(50)  default current user,
  min_udt    date    default    current date          ,
  min_mid    varchar(50),
  min_stat   varchar(50),
  chas_ix    numeric(18,0)  primary key,
  chas_no	 varchar(50)  not null  unique,
  model_ix   numeric(18,0)   
                            references min.df_gnb_model( model_ix ),
  eng_no		 varchar(50),
  cust_title varchar(50),
  address    varchar(200),
  cust_type  varchar(50), //STU/Private/Project
  reg_no     varchar(50),
  reg_dt     date,
  vhbl_co_ix numeric(18,0)  
                           references min.df_co( co_ix ),
  vhbl_ix	 numeric(18,0), // to be used later
  inv_no		 varchar(50),
  inv_dt	    date,
  dealer		 varchar(50),
  dealer_cd	 varchar(20),
  notes		 varchar(200),
  chas_slno_2		varchar(50),
  dealer_inv_no	varchar(50),
  dealer_inv_dt	date,
  key_cust_ix 	numeric(18,0) 
									  references min.df_gnb_key_cust( key_cust_ix ),
 dely_dt 		date
)
;				
grant all on min.df_gnb_chas to min_user
;

create table min.df_gnb_labr
( min_uid    	varchar(50)  default current user,
  min_udt    date    default    current date          ,
  min_mid    varchar(50),
  min_stat   varchar(50),
  notes      varchar(500),
  labr_ix    numeric(18,0)  primary key,
  labr_cd    char(15)      ,
  labr_title varchar(500)  not null,
  cost_grp	 varchar(25),
  for_principal	char(1),		// Y/N	
  time_hrs			numeric(5),
  time_min			numeric(2),
  our_hrs			numeric(7,2),	
  mf_hrs			numeric(7,2),
  mf_labr_cd		varchar(20),
  mojor_unit 		varchar(200),
  oh_yn 			char (1)
)
;
grant all on min.df_gnb_labr to min_user
;


create table min.df_gnb_labr_hrs
( 	labr_hrs_ix		numeric(18,0) 	primary key,
	labr_ix			numeric(18,0) 	not null 
											
											references min.df_gnb_labr( labr_ix ),   	
  	slno				numeric(4,0), 
	modelgrp_ix		numeric(18,0)	
											references min.df_gnb_modelgrp( modelgrp_ix ),  
	our_hrs			numeric(7,2),
	mf_hrs			numeric(7,2)
)
;
create index df_gnb_labr_hrs_I1 on min.df_gnb_labr_hrs( labr_ix )
;
grant all on min.df_gnb_labr_hrs to min_user
;


create table min.df_gnb_cont
( min_uid    	varchar(50)  default current user,
  min_udt    date    default    current date          ,
  min_mid    varchar(50),
  min_stat   varchar(50),
  notes      varchar(500),
  cont_ix    numeric(18,0)  primary key,
  cont_cd    char(15)      ,
  cont_title varchar(50)  not null,
  address    varchar(200),
  ac_ix      numeric(18,0)  not null 
                                	references min.df_ac( ac_ix ),
  labr_ix    numeric(18,0)  
                                references min.df_gnb_labr( labr_ix ),
  it_pan			varchar(100),
  type 			varchar(100)
)
;
grant all on min.df_gnb_cont to min_user
;

create table min.df_gnb_rjob
( min_uid    	varchar(50)  default current user,
  min_udt    date    		default    current date          ,
  min_mid    varchar(50),
  min_stat   varchar(50),
  rjob_ix    numeric(18,0)   primary key,
  rjob_no    varchar(50),
  doc_dt     date,
  cust_ix    numeric(18,0)  not null 
			      							 references min.df_gnb_cust( cust_ix ),
  co_ix      numeric(18,0)  not null 
                               		 references min.df_co( co_ix ),
  site_ix    numeric(18,0)  ,
  cust_title varchar(50),
  address    varchar(200),
  reg_no     varchar(50),
  reg_dt     date,
  eng_no     varchar(50),
  eng_model  varchar(50),
  chas_no    varchar(50),
  chas_model varchar(50),
  kms        numeric(10,0),
  rjob_desc  varchar(2000),
  cust_ordno varchar(50),
  cust_orddt date,
  rjob_type  varchar(15),
  warr_ordno varchar(50),
  cmpl_dt    date,
  sale_dt    date,
  unit_slno  varchar(50),      
  notes      varchar(500),
  chas_ix    numeric(18,0)  
			      				 references min.df_gnb_chas( chas_ix ),
  mf_ix      numeric(18,0)  
                            references min.df_gnb_mf( mf_ix ),
  kms_per_day				numeric(7,2),
  supp_complain_cd		varchar(10),  
  fault_cd			varchar(20),
  rjob_dtm 			datetime,
  mech_ix			numeric(18,0) 
										  references min.df_gnb_mech( mech_ix ),
  is_active			char(1),
  aggr_spec 		varchar(2000),
  VEHICLE_IN	 DATETIME
)
;

grant all on min.df_gnb_rjob to min_user
;
create index df_rjob_doc_dt on min.df_gnb_rjob( doc_dt )
;
create index df_rjob_active_rjobix on min.df_gnb_rjob( is_active, rjob_ix )
;

create table min.df_gnb_jobtype
( min_uid    	varchar(50) 	default current user,
  min_udt    	date         default     current date       		,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  jobtype_ix    numeric(18,0)	 primary key,
  jobtype_cd    char(10)    	 unique,
  jobtype_title varchar(50),
  srv_yn char (1),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_jobtype to min_user
;

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',511,'R','Repair');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',512,'W','Warranty');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',513,'P','PDI');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',514,'1','1st Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',515,'2','2nd Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',516,'3','3rd Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',517,'4','4th Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',518,'5','5th Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',519,'6','6th Free Srv');

commit ;


create table min.df_gnb_custtype
( min_uid    	varchar(50) 	default current user,
  min_udt    	date         default     current date       		,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  custtype_ix    numeric(18,0)	 primary key,
  custtype_cd    char(50)    	 unique,
  custtype_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_custtype to min_user
;

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',505,'STU','STU');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',506,'Private','Private');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',507,'Project','Project');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',508,'MARSHALL CORPN. LTD','MARSHALL CORPN. LTD');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',509,'PSV1/30','PSV1/30');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',510,'SENBO ENGG. LTD','SENBO ENGG. LTD');

commit ;


create table min.df_gnb_vehitype
( min_uid    	varchar(50) 	default current user,
  min_udt    	date         default     current date       		,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  vehitype_ix    numeric(18,0)	primary key,
  vehitype_cd    char(10)    	 	unique,
  vehitype_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_vehitype to min_user
;

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',501,'MDV','MDV');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',502,'LCV/ICV','LCV/ICV');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',503,'HGP','HGP');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',504,'JEEP','JEEP');

commit ;

drop view min.vdf_gnb_chas
;
create view min.vdf_gnb_chas as
select
	cs.chas_ix, 
	cs.chas_no, 
	cs.model_ix, 
	cs.eng_no,
  	(if sd.vhbl_ix is null  then cs.cust_title else cu.vcust_title endif) as cust_title,
  	(if sd.vhbl_ix is null then cs.address else cu.address endif) as address,
	cs.reg_no,
	cs.reg_dt,
	pd.vhbl_ix,
	sd.vhbl_ix as sale_vhbl_ix,
	(if pd.vhbl_ix is null then cs.inv_no else pd.vhbl_no endif) as inv_no,
	(if pd.vhbl_ix is null then cs.inv_dt else pd.vhbl_dt endif) as inv_dt,
	cs.dealer,
	cs.dealer_cd,
	(if pd.vhbl_ix is null then cs.vhbl_co_ix else ph.co_ix endif ) as vhbl_co_ix,
	cs.cust_type
	from 	min.df_gnb_chas cs
			left outer join min.vtr_gnb_v_purc_detl pd on cs.chas_ix = pd.chas_ix
			left outer join min.vtr_gnb_v_sale_detl sd on cs.chas_ix = sd.chas_ix
			left outer join min.df_gnb_vcust cu on sd.vcust_ix = cu.vcust_ix
			left outer join min.tr_gnb_v_vhbl ph on pd.vhbl_ix = ph.vhbl_ix
;
grant select on min.vdf_gnb_chas to min_user
;


//drop view min.vtr_gnb_v_sale_detl
//;
//drop view min.vtr_gnb_v_purc_detl
//;
//drop view min.vtr_gnb_v_sale
//;
//drop view min.vtr_gnb_v_purc
//;
//drop table min.tr_gnb_v_payout_detl
//;
//drop table min.tr_gnb_v_payout
//;
//drop table min.tr_gnb_v_slcomm_detl
//;
//drop table min.tr_gnb_v_slcomm
//;
//drop table min.tr_gnb_v_cladj_detl
//;
//drop table min.tr_gnb_v_cladj
//;
//drop table min.tr_gnb_v_claim_detl
//;
//drop table min.tr_gnb_v_claim
//;
//drop table min.tr_gnb_v_vhbl_detl
//;
//drop table min.tr_gnb_v_vhbl
//;
//drop table min.tr_gnb_v_chal_detl
//;
//drop table min.tr_gnb_v_chal
//;
//
//drop view min.vdf_gnb_pay_catg
//;
//drop table min.df_gnb_finc
//;
//drop table min.df_gnb_broker
//;
//drop table min.df_gnb_salsex
//;
//drop table min.df_gnb_salsmn
//;
//drop table min.df_gnb_vcust
//;
//drop table min.df_gnb_area
//;
//drop table min.df_gnb_incntv
//;
//

create table min.df_gnb_incntv
( min_uid    	varchar(50) 	default current user,
  min_udt    	date       		DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  incntv_ix    numeric(18,0)	primary key,
  incntv_cd    char(10)    	unique,
  incntv_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_incntv to min_user
;

create table min.df_gnb_area
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  area_ix    	numeric(18,0)  	 primary key,
  area_cd    	char(10)      	unique,
  area_title 	varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_area to min_user
;

create table min.df_gnb_salsmn
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  salsmn_ix  	numeric(18,0)  	primary key,
  salsmn_cd  	char(10)      	unique,
  salsmn_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_salsmn to min_user
;


create table min.df_gnb_vcust
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  vcust_ix  	numeric(18,0)  	primary key,
  vcust_cd  	char(10)      	unique,
  vcust_title 	varchar(50),
  address		varchar(250),	
  area_ix		numeric(18,0)	 
									references min.df_gnb_area( area_ix ),
  ac_ix			numeric(18,0)	
									references min.df_ac( ac_ix ),
 key_cust_ix 		numeric(18,0) 			
									references min.df_gnb_key_cust( key_cust_ix ),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_vcust to min_user
;

create table min.df_gnb_finc
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  finc_ix  		numeric(18,0)  	primary key,
  finc_cd  		char(10)      	 unique,
  finc_title 	varchar(50),
  address		varchar(250),	
  notes			varchar(250)
)	
;
grant all on min.df_gnb_finc to min_user
;


create table min.df_gnb_broker
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  broker_ix  	numeric(18,0)  	 primary key,
  broker_cd  	char(10)      	unique,
  broker_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_broker to min_user
;

create table min.df_gnb_salsex
( min_uid    	varchar(50) 	default current user,
  min_udt    	date          	DEFAULT current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  salsex_ix  	numeric(18,0)  	 primary key,
  salsex_cd  	char(10)      	unique,
  salsex_title varchar(50),
  notes			varchar(250)
)	
;
grant all on min.df_gnb_salsex to min_user
;


create view min.vdf_gnb_pay_catg
as
select 	'S' pay_catg, 
			'Salesman' pay_catg_title
	from min.df_co
union
select 	'F' pay_catg, 
			'Financier' pay_catg_title
	from min.df_co
union
select 	'B' pay_catg, 
			'Broker' pay_catg_title
	from min.df_co
union
select 	'C' pay_catg, 
			'Customer' pay_catg_title
	from min.df_co
union
select 	'X' pay_catg, 
			'Sales Executive' pay_catg_title
	from min.df_co
;
grant select on min.vdf_gnb_pay_catg to min_user
;




create table min.tr_gnb_v_chal
( min_uid    varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  chal_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0)  
					references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
					references min.df_gnb_mf( mf_ix ),  
  ref_no			varchar(15),
  doc_dt			date,
  vcust_ix		numeric(18,0) 
					references min.df_gnb_vcust( vcust_ix ),
  finc_ix		numeric(18,0) 
					references min.df_gnb_finc( finc_ix ),
  gp_no			varchar(20),
  gp_dt			date,
  model_ix		numeric(18,0) 
					references min.df_gnb_model( model_ix ),
  place			varchar(50),
  qnty			numeric(5,0),
  narration		varchar(50),
  extra_items	varchar(500),
  short_items	varchar(500),
  battery		varchar(500),
  tyres			varchar(500),
  other			varchar(500),
  notes			varchar(500)
)
;
grant all on min.tr_gnb_v_chal to min_user
;
create unique index tr_gnb_v_chal_no on min.tr_gnb_v_chal( ref_no )
;

create table min.tr_gnb_v_chal_detl
( chal_ix		numeric(18,0) not null 
					references min.tr_gnb_v_chal( chal_ix ),  
  chal_detl_ix	numeric(18,0)  primary key,
  slno			numeric(18,0), 
  rjob_ix		numeric(18,0) 
					references min.df_gnb_rjob( rjob_ix )
)
;
grant all on min.tr_gnb_v_chal_detl to min_user
;
create index tr_gnb_v_chal_detl_I1 on min.tr_gnb_v_chal_detl( chal_ix )
; 
create unique index tr_gnb_v_chal_detl_I2 on min.tr_gnb_v_chal_detl( rjob_ix )
; 

create table min.tr_gnb_v_vhbl
( min_uid    varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  vhbl_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0) 
					references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
					references min.df_gnb_mf( mf_ix ),  
  doc_type		char(1),  // P=Our Purchase, D=Direct Sale(no FA post), S=Our Sale
  ref_no			varchar(15),
  doc_dt			date,
  doc_type_2	char(1),
  supp_bill_no	varchar(25),
  supp_bill_dt	date,
  vcust_ix		numeric(18,0) 
					references min.df_gnb_vcust( vcust_ix ),
  finc_ix		numeric(18,0) 
					references min.df_gnb_finc( finc_ix ),
  ord_no			varchar(20),
  ord_dt			date,
  do_no			varchar(20),
  do_dt			date,
  do_amt			numeric(12,2),
  terms			varchar(50),
  model_ix		numeric(18,0) 
					references min.df_gnb_model( model_ix ),
  qnty			numeric(5,0),
  item_value	numeric(12,2),
  body_amt		numeric(12,2),
  disc_perc		numeric(6,2),
  disc_amt		numeric(12,2),
  bill_value	numeric(12,2),
  pb_ix			numeric(18,0)  
					references min.df_pb( pb_ix ),
  ac_ix_ps		numeric(18,0)  
               references min.df_ac( ac_ix ),
  fa_ix			numeric(18,0)  
               references min.tr_fa( fa_ix ),
  narration		varchar(50),
  notes			varchar(500),
  place        varchar(50),
  othr_exp_amt	numeric(12,2),
  adj_id 		numeric(18,0),
  excs_amt				numeric(12,2),
  cess_amt				numeric(12,2),
  stax_ix				numeric(18,0) 
               references min.df_gnb_stax( stax_ix ) ,
  stax_rt				numeric(6,2),
  stax_amt				numeric(12,2),
  surc_rt				numeric(6,2),
  surc_amt				numeric(12,2),
  insu_amt				numeric(12,2),
  othr_exp_desc				varchar(500),
  dlr_type				char(1)
)
;
grant all on min.tr_gnb_v_vhbl to min_user
;
create unique index tr_gnb_v_vhbl_no on min.tr_gnb_v_vhbl( ref_no )
;


create table min.tr_gnb_v_vhbl_detl
( vhbl_ix		numeric(18,0) not null 
					references min.tr_gnb_v_vhbl( vhbl_ix ),  
  vhbl_detl_ix	numeric(18,0)   primary key,
  slno			numeric(18,0), 
  doc_type		char(1),  // P/D/S
  chas_ix		numeric(18,0)  
					references min.df_gnb_chas( chas_ix ),
  amt				numeric(12,2),
  cost_amt		numeric(12,2),
  vhbl_no		varchar(15),
  vhbl_dt		date,
  supp_bill_no	varchar(25),
  supp_bill_dt	date,
  vcust_ix		numeric(18,0),
  finc_ix		numeric(18,0),
  chas_ix_pur  numeric(18,0),
  chas_ix_sal  numeric(18,0)
)
;
grant all on min.tr_gnb_v_vhbl_detl to min_user
;
create index tr_gnb_v_vhbl_detl_I1 on min.tr_gnb_v_vhbl_detl( vhbl_ix )
; 
create index tr_gnb_v_vhbl_detl_I2 on min.tr_gnb_v_vhbl_detl( chas_ix )
; 
create unique index tr_gnb_v_vhbl_detl_purch_chas on min.tr_gnb_v_vhbl_detl( chas_ix_pur )
; 
create unique index tr_gnb_v_vhbl_detl_sale_chas on min.tr_gnb_v_vhbl_detl( chas_ix_sal )
; 



create table min.tr_gnb_v_claim
( min_uid    varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  claim_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0)  
					references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
					references min.df_gnb_mf( mf_ix ),  
  ref_no			varchar(15),
  doc_dt			date,
  incntv_ix		numeric(18,0) 
					references min.df_gnb_incntv( incntv_ix ),
  doc_value		numeric(12,2),  
  notes			varchar(500)
)
;
grant all on min.tr_gnb_v_claim to min_user
;
create unique index tr_gnb_v_claim_no on min.tr_gnb_v_claim( ref_no )
;

create table min.tr_gnb_v_claim_detl
( claim_ix		numeric(18,0) not null 
					references min.tr_gnb_v_claim( claim_ix ),  
  claim_detl_ix	numeric(18,0) primary key,
  slno			numeric(18,0), 
  vhbl_ix		numeric(18,0) 
					references min.tr_gnb_v_vhbl( vhbl_ix ),
  claim_no		varchar(15),
  claim_dt		date,
  incntv_ix		numeric(18,0),
  amt				numeric(12,2),
  notes			varchar(50)
)
;
grant all on min.tr_gnb_v_claim_detl to min_user
;
create index tr_gnb_v_claim_detl_I1 on min.tr_gnb_v_claim_detl( claim_ix )
; 
create unique index tr_gnb_v_claim_detl_I2 on min.tr_gnb_v_claim_detl( vhbl_ix, incntv_ix )
; 


create table min.tr_gnb_v_cladj
( min_uid    varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  cladj_ix		numeric(18,0) primary key,
  co_ix			numeric(18,0)  
					references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
					references min.df_gnb_mf( mf_ix ),  
  doc_type		char(1), //A=Acceptance(FA Post), R=Rejection
  ref_no			varchar(15),
  doc_dt			date,
  incntv_ix		numeric(18,0) 
					references min.df_gnb_incntv( incntv_ix ),
  doc_value		numeric(12,2),  
  pb_ix			numeric(18,0) 
					references min.df_pb( pb_ix ),
  ac_ix_cr		numeric(18,0) 
               references min.df_ac( ac_ix ),
  fa_ix			numeric(18,0) 
               references min.tr_fa( fa_ix ),
  ac_ix_dr		numeric(18,0) 
               references min.df_ac( ac_ix ),
  narration		varchar(50),
  notes			varchar(500)
)
;
grant all on min.tr_gnb_v_cladj to min_user
;
create unique index tr_gnb_v_cladj_ref_no on min.tr_gnb_v_cladj( ref_no )
;

create table min.tr_gnb_v_cladj_detl
( cladj_ix		numeric(18,0) not null 
					references min.tr_gnb_v_cladj( cladj_ix ),  
  cladj_detl_ix	numeric(18,0)  primary key,
  slno			numeric(18,0), 
  doc_type		char(1), //A=Acceptance, R=Rejection
  vhbl_ix		numeric(18,0) 
					references min.tr_gnb_v_vhbl( vhbl_ix ),
  cladj_no		varchar(15),
  cladj_dt		date,
  incntv_ix		numeric(18,0),
  amt				numeric(12,2), 
  notes			varchar(50)
)
;
grant all on min.tr_gnb_v_cladj_detl to min_user
;
create index tr_gnb_v_cladj_detl_I1 on min.tr_gnb_v_cladj_detl( cladj_ix )
; 
create index tr_gnb_v_cladj_detl_I2 on min.tr_gnb_v_cladj_detl( vhbl_ix )
; 

create table min.tr_gnb_v_slcomm
( min_uid    varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  slcomm_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0)  
					references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
					references min.df_gnb_mf( mf_ix ),  
  ref_no			varchar(15),
  doc_dt			date,
  salsmn_ix		numeric(18,0) 
					references min.df_gnb_salsmn( salsmn_ix ),
  doc_value		numeric(12,2),  
  notes			varchar(500)
)
;
grant all on min.tr_gnb_v_slcomm to min_user
;
create unique index tr_gnb_v_slcomm_ref_no on min.tr_gnb_v_slcomm( ref_no )
;

create table min.tr_gnb_v_slcomm_detl
( slcomm_ix		numeric(18,0) not null 
					references min.tr_gnb_v_slcomm( slcomm_ix ),  
  slcomm_detl_ix	numeric(18,0)  primary key,
  slno			numeric(18,0), 
  vhbl_ix		numeric(18,0) 
					references min.tr_gnb_v_vhbl( vhbl_ix ),
  slcomm_no		varchar(15),
  slcomm_dt		date,
  salsmn_ix		numeric(18,0),
  amt				numeric(12,2), 
  notes			varchar(50)
)
;
grant all on min.tr_gnb_v_slcomm_detl to min_user
;
create index tr_gnb_v_slcomm_detl_I1 on min.tr_gnb_v_slcomm_detl( slcomm_ix )
; 
create unique index tr_gnb_v_slcomm_detl_I2 on min.tr_gnb_v_slcomm_detl( vhbl_ix )
; 


create table min.tr_gnb_v_payout
( min_uid    varchar(50) default current user,
  min_udt		date   default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  payout_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0) 
        	        references min.df_co( co_ix ),  
  mf_ix			numeric(18,0) 
			references min.df_gnb_mf( mf_ix ),  
  ref_no		varchar(15),
  doc_dt		date,
  doc_value		numeric(12,2),  
  pay_catg		char(1), 
  broker_ix		numeric(18,0) 
		        references min.df_gnb_broker( broker_ix ),
  salsex_ix		numeric(18,0) 
			references min.df_gnb_salsex( salsex_ix ),
  adj_id                numeric(18,0),
  pb_ix			numeric(18,0) 
			references min.df_pb( pb_ix ),
  fa_ix			numeric(18,0) 
                        references min.tr_fa( fa_ix ),
  ac_ix_dr		numeric(18,0) 
                        references min.df_ac( ac_ix ),
  ac_ix_cr		numeric(18,0) 
                        references min.df_ac( ac_ix ),
  cq_no			varchar(20),
  cq_clg_dt		date,
  narration		varchar(500)
)
;
grant all on min.tr_gnb_v_payout to min_user
;
create unique index tr_gnb_v_payout_ref_no on min.tr_gnb_v_payout( ref_no )
;

create table min.tr_gnb_v_payout_detl
( payout_ix		numeric(18,0) not null 
                        		references min.tr_gnb_v_payout( payout_ix ),  
  payout_detl_ix	numeric(18,0)  primary key,
  slno			numeric(18,0),  
  amt		   	numeric(12,2), 
  vhbl_ix		numeric(18,0) not null 
                            references min.tr_gnb_v_vhbl( vhbl_ix ),
  notes  		varchar(50),
  pay_catg		char(1) 
 )
;
grant all on min.tr_gnb_v_payout_detl to min_user
;
create index tr_gnb_v_payout_detl_I1 on min.tr_gnb_v_payout_detl( payout_ix )
; 
create unique index tr_gnb_v_payout_detl_I2 on min.tr_gnb_v_payout_detl( vhbl_ix, pay_catg )
; 

create view min.vtr_gnb_v_purc
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('P','D')
;
grant all on min.vtr_gnb_v_purc to min_user
;

create view min.vtr_gnb_v_sale
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('S','D')
;
grant all on min.vtr_gnb_v_sale to min_user
;
			
create view min.vtr_gnb_v_purc_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('P','D')
;
grant all on min.vtr_gnb_v_purc_detl to min_user
;

create view min.vtr_gnb_v_sale_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('S','D')
;
grant all on min.vtr_gnb_v_sale_detl to min_user
;
			
						
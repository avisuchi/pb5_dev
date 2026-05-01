
//drop view vtr_gnb_v_sale_detl
//;
//drop view vtr_gnb_v_purc_detl
//;
//drop view vtr_gnb_v_sale
//;
//drop view vtr_gnb_v_purc
//;
//drop table tr_gnb_v_payout_detl
//;
//drop table tr_gnb_v_payout
//;
//drop table tr_gnb_v_slcomm_detl
//;
//drop table tr_gnb_v_slcomm
//;
//drop table tr_gnb_v_cladj_detl
//;
//drop table tr_gnb_v_cladj
//;
//drop table tr_gnb_v_claim_detl
//;
//drop table tr_gnb_v_claim
//;
//drop table tr_gnb_v_vhbl_detl
//;
//drop table tr_gnb_v_vhbl
//;
//drop table tr_gnb_v_chal_detl
//;
//drop table tr_gnb_v_chal
//;

//drop view vdf_gnb_pay_cat
//;
//drop table df_gnb_finc
//;
//drop table df_gnb_broker
//;
//drop table df_gnb_salsex
//;
//drop table df_gnb_salsmn
//;
//drop table df_gnb_vcust
//;
//drop table df_gnb_area
//;
//drop table df_gnb_incntv
//;
//

create table df_gnb_incntv
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  incntv_ix    number(18,0)	constraint df_gnb_incntv_PK primary key,
  incntv_cd    char(10)    	constraint df_gnb_incntv_cd_upper_case 
                           	check( incntv_cd = upper( incntv_cd ) )
										constraint df_gnb_incntv_U1 unique,
  incntv_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_incntv to min_user
;

create table df_gnb_area
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  area_ix    	number(18,0)  	constraint df_gnb_area_PK primary key,
  area_cd    	char(10)      	constraint df_gnb_area_cd_upper_case 
                           	check( area_cd = upper( area_cd ) )
										constraint df_gnb_area_U1 unique,
  area_title 	varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_area to min_user
;

create table df_gnb_salsmn
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  salsmn_ix  	number(18,0)  	constraint df_gnb_salsmn_PK primary key,
  salsmn_cd  	char(10)      	constraint df_gnb_salsmn_cd_upper_case 
                           	check( salsmn_cd = upper( salsmn_cd ) )
										constraint df_gnb_salsmn_U1 unique,
  salsmn_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_salsmn to min_user
;


create table df_gnb_vcust
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  vcust_ix  	number(18,0)  	constraint df_gnb_vcust_PK primary key,
  vcust_cd  	char(10)      	constraint df_gnb_vcust_cd_upper_case 
                           	check( vcust_cd = upper( vcust_cd ) )
										constraint df_gnb_vcust_U1 unique,
  vcust_title 	varchar2(50),
  address		varchar2(250),	
  area_ix		number(18,0)	constraint df_gnb_vcust_F1 
										references df_gnb_area( area_ix ),
  ac_ix			number(18,0)	constraint df_gnb_vcust_F2
					references df_ac( ac_ix ),
 key_cust_ix 		number(18,0) 
			constraint df_gnb_vcust_F3 
			references min.df_gnb_key_cust( key_cust_ix ),
  notes			varchar2(250)
)	
;
grant all on df_gnb_vcust to min_user
;

create table df_gnb_finc
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  finc_ix  		number(18,0)  	constraint df_gnb_finc_PK primary key,
  finc_cd  		char(10)      	constraint df_gnb_finc_cd_upper_case 
                           	check( finc_cd = upper( finc_cd ) )
										constraint df_gnb_finc_U1 unique,
  finc_title 	varchar2(50),
  address		varchar2(250),	
  notes			varchar2(250)
)	
;
grant all on df_gnb_finc to min_user
;


create table df_gnb_broker
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  broker_ix  	number(18,0)  	constraint df_gnb_broker_PK primary key,
  broker_cd  	char(10)      	constraint df_gnb_broker_cd_upper_case 
                           	check( broker_cd = upper( broker_cd ) )
										constraint df_gnb_broker_U1 unique,
  broker_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_broker to min_user
;

create table df_gnb_salsex
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  salsex_ix  	number(18,0)  	constraint df_gnb_salsex_PK primary key,
  salsex_cd  	char(10)      	constraint df_gnb_salsex_cd_upper_case 
                           	check( salsex_cd = upper( salsex_cd ) )
										constraint df_gnb_salsex_U1 unique,
  salsex_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_salsex to min_user
;


create view vdf_gnb_pay_catg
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
grant select on vdf_gnb_pay_catg to min_user
;




create table tr_gnb_v_chal
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  chal_ix		number(18,0) constraint tr_gnb_v_chal_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_chal_F1 
					references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_chal_F2
					references df_gnb_mf( mf_ix ),  
  ref_no			varchar2(15),
  doc_dt			date,
  vcust_ix		number(18,0) constraint tr_gnb_v_chal_F3
					references df_gnb_vcust( vcust_ix ),
  finc_ix		number(18,0) constraint tr_gnb_v_chal_F4
					references df_gnb_finc( finc_ix ),
  gp_no			varchar2(20),
  gp_dt			date,
  model_ix		number(18,0) constraint tr_gnb_v_chal_F5
					references df_gnb_model( model_ix ),
  place			varchar2(50),
  qnty			number(5,0),
  narration		varchar2(50),
  extra_items	varchar2(500),
  short_items	varchar2(500),
  battery		varchar2(500),
  tyres			varchar2(500),
  others			varchar2(500),
  notes			varchar2(500)
)
;
grant all on tr_gnb_v_chal to min_user
;
create unique index tr_gnb_v_chal_no on tr_gnb_v_chal( ref_no )
;

create table tr_gnb_v_chal_detl
( chal_ix		number(18,0) not null constraint tr_gnb_v_chal_detl_F1
					references tr_gnb_v_chal( chal_ix ),  
  chal_detl_ix	number(18,0) constraint tr_gnb_v_chal_detl_PK primary key,
  slno			number(18,0), 
  rjob_ix		number(18,0) constraint tr_gnb_v_chal_detl_F2
					references df_gnb_rjob( rjob_ix )
)
;
grant all on tr_gnb_v_chal_detl to min_user
;
create index tr_gnb_v_chal_detl_I1 on tr_gnb_v_chal_detl( chal_ix )
; 
create unique index tr_gnb_v_chal_detl_I2 on tr_gnb_v_chal_detl( rjob_ix )
; 

create table tr_gnb_v_vhbl
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  vhbl_ix		number(18,0) constraint tr_gnb_v_vhbl_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_vhbl_F1 
					references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_vhbl_F2
					references df_gnb_mf( mf_ix ),  
  doc_type		char(1),  // P=Our Purchase, D=Direct Sale(no FA post), S=Our Sale
  ref_no			varchar2(15),
  doc_dt			date,
  doc_type_2	char(1),
  supp_bill_no	varchar2(25),
  supp_bill_dt	date,
  vcust_ix		number(18,0) constraint tr_gnb_v_vhbl_F3
					references df_gnb_vcust( vcust_ix ),
  finc_ix		number(18,0) constraint tr_gnb_v_vhbl_F4
					references df_gnb_finc( finc_ix ),
  ord_no			varchar2(20),
  ord_dt			date,
  do_no			varchar2(20),
  do_dt			date,
  do_amt			number(12,2),
  terms			varchar2(50),
  model_ix		number(18,0) constraint tr_gnb_v_vhbl_F5
					references df_gnb_model( model_ix ),
  qnty			number(5,0),
  item_value	number(12,2),
  body_amt		number(12,2),
  disc_perc		number(6,2),
  disc_amt		number(12,2),
  bill_value	number(12,2),
  pb_ix			number(18,0)  constraint tr_gnb_v_vhbl_F6
					references df_pb( pb_ix ),
  ac_ix_ps		number(18,0)  constraint tr_gnb_v_vhbl_F7
               references df_ac( ac_ix ),
  fa_ix			number(18,0)  constraint tr_gnb_v_vhbl_F8
               references tr_fa( fa_ix ),
  narration		varchar2(50),
  notes			varchar2(500),
  place        varchar2(50),
  othr_exp_amt	number(12,2),
  adj_id 		number(18,0),
  excs_amt				number(12,2),
  cess_amt				number(12,2),
  stax_ix				number(18,0) constraint tr_gnb_v_vhbl_F9
               references df_gnb_stax( stax_ix ) ,
  stax_rt				number(6,2),
  stax_amt				number(12,2),
  surc_rt				number(6,2),
  surc_amt				number(12,2),
  insu_amt				number(12,2),
  othr_exp_desc				varchar2(500),
  dlr_type				char(1),
  dely_chrgs 			number(12,2),
  inexp_amt 			number(12,2),
  inexp_coll_amt 			number(12,2),
  treg_amt 				number(12,2),
  treg_coll_amt 			number(12,2),
  fuel_chrgs 			number(12,2),
  insu_coll_amt 			number(12,2),
  other_pybl_amt 			number(12,2),
  tds_ded_amt 			number(12,2),
  tds_dep_dt 			date
)
;
grant all on tr_gnb_v_vhbl to min_user
;
create unique index tr_gnb_v_vhbl_no on tr_gnb_v_vhbl( ref_no )
;


create table tr_gnb_v_vhbl_detl
( vhbl_ix		number(18,0) not null constraint tr_gnb_v_vhbl_detl_F1
					references tr_gnb_v_vhbl( vhbl_ix ),  
  vhbl_detl_ix	number(18,0) constraint tr_gnb_v_vhbl_detl_PK primary key,
  slno			number(18,0), 
  doc_type		char(1),  // P/D/S
  chas_ix		number(18,0) constraint tr_gnb_v_vhbl_detl_F2 
					references df_gnb_chas( chas_ix ),
  amt				number(12,2),
  cost_amt		number(12,2),
  vhbl_no		varchar2(15),
  vhbl_dt		date,
  supp_bill_no	varchar2(25),
  supp_bill_dt	date,
  vcust_ix		number(18,0),
  finc_ix		number(18,0),
  chas_ix_pur  number(18,0),
  chas_ix_sal  number(18,0)
)
;
grant all on tr_gnb_v_vhbl_detl to min_user
;
create index tr_gnb_v_vhbl_detl_I1 on tr_gnb_v_vhbl_detl( vhbl_ix )
; 
create index tr_gnb_v_vhbl_detl_I2 on tr_gnb_v_vhbl_detl( chas_ix )
; 
create unique index tr_gnb_v_vhbl_detl_purch_chas on tr_gnb_v_vhbl_detl( chas_ix_pur )
; 
create unique index tr_gnb_v_vhbl_detl_sale_chas on tr_gnb_v_vhbl_detl( chas_ix_sal )
; 



create table tr_gnb_v_claim
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  claim_ix		number(18,0) constraint tr_gnb_v_claim_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_claim_F1 
					references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_claim_F2
					references df_gnb_mf( mf_ix ),  
  ref_no			varchar2(15),
  doc_dt			date,
  incntv_ix		number(18,0) constraint tr_gnb_v_claim_F3
					references df_gnb_incntv( incntv_ix ),
  doc_value		number(12,2),  
  notes			varchar2(500)
)
;
grant all on tr_gnb_v_claim to min_user
;
create unique index tr_gnb_v_claim_no on tr_gnb_v_claim( ref_no )
;

create table tr_gnb_v_claim_detl
( claim_ix		number(18,0) not null constraint tr_gnb_v_claim_detl_F1
					references tr_gnb_v_claim( claim_ix ),  
  claim_detl_ix	number(18,0) constraint tr_gnb_v_claim_detl_PK primary key,
  slno			number(18,0), 
  vhbl_ix		number(18,0) constraint tr_gnb_v_claim_detl_F2 
					references tr_gnb_v_vhbl( vhbl_ix ),
  claim_no		varchar2(15),
  claim_dt		date,
  incntv_ix		number(18,0),
  amt				number(12,2),
  notes			varchar2(50)
)
;
grant all on tr_gnb_v_claim_detl to min_user
;
create index tr_gnb_v_claim_detl_I1 on tr_gnb_v_claim_detl( claim_ix )
; 
create unique index tr_gnb_v_claim_detl_I2 on tr_gnb_v_claim_detl( vhbl_ix, incntv_ix )
; 


create table tr_gnb_v_cladj
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  cladj_ix		number(18,0) constraint tr_gnb_v_cladj_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_cladj_F1 
					references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_cladj_F2
					references df_gnb_mf( mf_ix ),  
  doc_type		char(1), //A=Acceptance(FA Post), R=Rejection
  ref_no			varchar2(15),
  doc_dt			date,
  incntv_ix		number(18,0) constraint tr_gnb_v_cladj_F3
					references df_gnb_incntv( incntv_ix ),
  doc_value		number(12,2),  
  pb_ix			number(18,0) constraint tr_gnb_v_cladj_F4
					references df_pb( pb_ix ),
  ac_ix_cr		number(18,0) constraint tr_gnb_v_cladj_F5
               references df_ac( ac_ix ),
  fa_ix			number(18,0) constraint tr_gnb_v_cladj_F6
               references tr_fa( fa_ix ),
  ac_ix_dr		number(18,0) constraint tr_gnb_v_cladj_F7
               references df_ac( ac_ix ),
  narration		varchar2(50),
  notes			varchar2(500)
)
;
grant all on tr_gnb_v_cladj to min_user
;
create unique index tr_gnb_v_cladj_ref_no on tr_gnb_v_cladj( ref_no )
;

create table tr_gnb_v_cladj_detl
( cladj_ix		number(18,0) not null constraint tr_gnb_v_cladj_detl_F1
					references tr_gnb_v_cladj( cladj_ix ),  
  cladj_detl_ix	number(18,0) constraint tr_gnb_v_cladj_detl_PK primary key,
  slno			number(18,0), 
  doc_type		char(1), //A=Acceptance, R=Rejection
  vhbl_ix		number(18,0) constraint tr_gnb_v_cladj_detl_F2 
					references tr_gnb_v_vhbl( vhbl_ix ),
  cladj_no		varchar2(15),
  cladj_dt		date,
  incntv_ix		number(18,0),
  amt				number(12,2), 
  notes			varchar2(50)
)
;
grant all on tr_gnb_v_cladj_detl to min_user
;
create index tr_gnb_v_cladj_detl_I1 on tr_gnb_v_cladj_detl( cladj_ix )
; 
create index tr_gnb_v_cladj_detl_I2 on tr_gnb_v_cladj_detl( vhbl_ix )
; 

create table tr_gnb_v_slcomm
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  slcomm_ix		number(18,0) constraint tr_gnb_v_slcomm_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_slcomm_F1 
					references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_slcomm_F2
					references df_gnb_mf( mf_ix ),  
  ref_no			varchar2(15),
  doc_dt			date,
  salsmn_ix		number(18,0) constraint tr_gnb_v_slcomm_F3
					references df_gnb_salsmn( salsmn_ix ),
  doc_value		number(12,2),  
  notes			varchar2(500)
)
;
grant all on tr_gnb_v_slcomm to min_user
;
create unique index tr_gnb_v_slcomm_ref_no on tr_gnb_v_slcomm( ref_no )
;

create table tr_gnb_v_slcomm_detl
( slcomm_ix		number(18,0) not null constraint tr_gnb_v_slcomm_detl_F1
					references tr_gnb_v_slcomm( slcomm_ix ),  
  slcomm_detl_ix	number(18,0) constraint tr_gnb_v_slcomm_detl_PK primary key,
  slno			number(18,0), 
  vhbl_ix		number(18,0) constraint tr_gnb_v_slcomm_detl_F2 
					references tr_gnb_v_vhbl( vhbl_ix ),
  slcomm_no		varchar2(15),
  slcomm_dt		date,
  salsmn_ix		number(18,0),
  amt				number(12,2), 
  notes			varchar2(50)
)
;
grant all on tr_gnb_v_slcomm_detl to min_user
;
create index tr_gnb_v_slcomm_detl_I1 on tr_gnb_v_slcomm_detl( slcomm_ix )
; 
create unique index tr_gnb_v_slcomm_detl_I2 on tr_gnb_v_slcomm_detl( vhbl_ix )
; 


create table tr_gnb_v_payout
( min_uid		number default uid,
  min_udt		date   default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  payout_ix		number(18,0) constraint tr_gnb_v_payout_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_v_payout_F1 
        	        references df_co( co_ix ),  
  mf_ix			number(18,0) constraint tr_gnb_v_payout_F2
			references df_gnb_mf( mf_ix ),  
  ref_no		varchar2(15),
  doc_dt		date,
  doc_value		number(12,2),  
  pay_catg		char(1), 
  broker_ix		number(18,0) constraint tr_gnb_v_payout_F3
		        references df_gnb_broker( broker_ix ),
  salsex_ix		number(18,0) constraint tr_gnb_v_payout_F4
			references df_gnb_salsex( salsex_ix ),
  adj_id                number(18,0),
  pb_ix			number(18,0) constraint tr_gnb_v_payout_F5
			references df_pb( pb_ix ),
  fa_ix			number(18,0) constraint tr_gnb_v_payout_F6
                        references tr_fa( fa_ix ),
  ac_ix_dr		number(18,0) constraint tr_gnb_v_payout_F7
                        references df_ac( ac_ix ),
  ac_ix_cr		number(18,0) constraint tr_gnb_v_payout_F8
                        references df_ac( ac_ix ),
  cq_no			varchar2(20),
  cq_clg_dt		date,
  narration		varchar2(500)
)
;
grant all on tr_gnb_v_payout to min_user
;
create unique index tr_gnb_v_payout_ref_no on tr_gnb_v_payout( ref_no )
;

create table tr_gnb_v_payout_detl
( payout_ix		number(18,0) not null constraint tr_gnb_v_payout_detl_F1
                        		references tr_gnb_v_payout( payout_ix ),  
  payout_detl_ix	number(18,0) constraint tr_gnb_v_payout_detl_PK primary key,
  slno			number(18,0),  
  amt		   	number(12,2), 
  vhbl_ix		number(18,0) not null constraint tr_gnb_v_payout_detl_F2 
                            references tr_gnb_v_vhbl( vhbl_ix ),
  notes  		varchar2(50),
  pay_catg		char(1) 
 )
;
grant all on tr_gnb_v_payout_detl to min_user
;
create index tr_gnb_v_payout_detl_I1 on tr_gnb_v_payout_detl( payout_ix )
; 
create unique index tr_gnb_v_payout_detl_I2 on tr_gnb_v_payout_detl( vhbl_ix, pay_catg )
; 

create view vtr_gnb_v_purc
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('P','D')
;
grant all on vtr_gnb_v_purc to min_user
;

create view vtr_gnb_v_sale
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('S','D')
;
grant all on vtr_gnb_v_sale to min_user
;
			
create view vtr_gnb_v_purc_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('P','D')
;
grant all on vtr_gnb_v_purc_detl to min_user
;

create view vtr_gnb_v_sale_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('S','D')
;
grant all on vtr_gnb_v_sale_detl to min_user
;
			
						
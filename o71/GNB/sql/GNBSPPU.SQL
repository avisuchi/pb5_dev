////drop view vdf_gnb_dcn1_type
////;
////drop table tr_gnb_dcn1_idetl
////;
////drop table tr_gnb_dcn1_cdetl
////;
////drop table tr_gnb_dcn1
////;
////drop table xf_import_txt_data
////;
////drop table tr_gnb_sppu_spr_detl
////;
////drop table tr_gnb_sppu_spr
////;
////drop table tr_gnb_sppu_purc_detl
////;
////drop table tr_gnb_sppu_purc
////;
////drop table tr_gnb_sppu_lpur_detl
////;
////drop table tr_gnb_sppu_lpur
////;
////drop table tr_gnb_sppu_ind_detl
////;
////drop table tr_gnb_sppu_ind_edetl
////;
////drop table tr_gnb_sppu_ind
////;
////drop table df_gnb_sppu_schd
////;
////drop table df_gnb_supp_co
////;
////drop table df_gnb_supp
////;
////drop table df_gnb_item_sl
////;
////drop table df_gnb_item_disc_cd
////;
////drop table df_gnb_mf
////;
////
create table df_gnb_mf
( min_uid	number        default UID,
  min_udt   date          DEFAULT sysdate,
  min_mid   varchar2(50),
  min_stat  varchar2(50),
  notes     varchar2(500),
  mf_ix	   number(18,0)  constraint df_gnb_mf_PK primary key,
  mf_cd  	char(15)      constraint df_gnb_mf_cd_upper_case 
                               check( mf_cd = upper( mf_cd ) ),
  mf_title	varchar2(50) not null,
  is_principal   	char(1) not null constraint df_gnb_mf_is_principal 
                               check( is_principal in ('Y','N')),
  sppu_lpur_ac_ix	number(18,0)  constraint df_gnb_mf_F1 
                                references df_ac( ac_ix ),
  spbl_ac_ix_c		number(18,0)  constraint df_gnb_mf_F2 
                                references df_ac( ac_ix ),
  spbl_ac_ix_d		number(18,0)  constraint df_gnb_mf_F3 
                                references df_ac( ac_ix ),
  spbl_ac_ix_g		number(18,0)  constraint df_gnb_mf_F4 
                                references df_ac( ac_ix ),
  vhbl_fa_post_id_purc				varchar2(50),
  vhbl_fa_post_id_sale				varchar2(50),
  vhbl_ac_ix_purc number(18,0) 	constraint df_gnb_mf_f7
											references df_ac( ac_ix )
)
;
grant all on df_gnb_mf to min_user
;


create table df_gnb_item_disc_cd
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  item_disc_cd_ix number(18,0)  constraint df_gnb_item_disc_cd_PK primary key,
  from_dt	 date,
  disc_perc	 number(6,2),
  disc_cd	 char(4)
)	
;
grant all on df_gnb_item_disc_cd to min_user
;

create table df_gnb_item_sl
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  item_sl_ix number(18,0)  constraint df_gnb_item_sl_PK primary key,
  from_dt	 date,	
  item_ix		number(18,0) not null constraint tr_gnb_item_sl_F1 
				references df_item( item_ix ),
  item_sl	 char(6),
  grp_cd	 char(4)		
)
;
grant all on df_gnb_item_sl to min_user
;

create table df_gnb_supp
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  supp_ix    number(18,0)  constraint df_gnb_supp_PK primary key,
  supp_cd    char(15)      constraint df_gnb_supp_cd_upper_case 
                               check( supp_cd = upper( supp_cd ) ),
  supp_title varchar2(50)  not null,
  address    varchar2(200),
  stax_no    varchar2(200),
  supp_type  varchar2(10),
  ac_ix      number(18,0)  not null constraint df_gnb_supp_F1 
                                references df_ac( ac_ix ),
  stax_ix    number(18,0)  constraint df_gnb_supp_F2 
                                references df_gnb_stax( stax_ix ),
  rc_no 		varchar2(50) 	
)
;
grant all on df_gnb_supp to min_user
;

create table df_gnb_supp_co
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  supp_co_ix number(18,0)  constraint df_gnb_supp_co_PK primary key,
  co_ix	number(18,0) not null constraint df_gnb_supp_co_F1 
				references df_co( co_ix ),  
  supp_ix	number(18,0) not null constraint df_gnb_supp_co_F2
				references df_gnb_supp( supp_ix ),
  dealer_cd	char(10)
)
;
grant all on df_gnb_supp_co to min_user
;
create unique index df_gnb_supp_co_I1 on min.df_gnb_supp_co( co_ix )
;

create table df_gnb_sppu_schd
( min_uid	number	default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  schd_ix	number(18,0) constraint df_gnb_sppu_schd_PK primary key,
  from_ind_dt	date,
  ind_type	varchar2(15),
  sl_no	number(2,0),
  from_dt	date,
  upto_dt	date,
  notes	varchar2(500),
  valid_days	number(5,0)
)
;
grant all on df_gnb_sppu_schd to min_user
;


create table tr_gnb_sppu_ind
( min_uid	number	default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  ind_ix	number(18,0) constraint tr_gnb_sppu_ind_PK primary key,
  co_ix	number(18,0) not null constraint tr_gnb_sppu_ind_F1 
				references df_co( co_ix ),  
  ind_type	varchar2(15), 
  ind_no	varchar2(20),
  ind_dt	date,
  supp_ix	number(18,0) not null constraint tr_gnb_sppu_ind_F2
				references df_gnb_supp( supp_ix ),
  veh_owner		varchar2(50),
  veh_no		varchar2(50),
  chassis_no	varchar2(50),
  engine_no		varchar2(50),
  model		varchar2(50),
  trans_mode	varchar2(50)
)  	
;
grant all on tr_gnb_sppu_ind to min_user
;


create table tr_gnb_sppu_ind_edetl
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  ind_ix		number(18,0) not null constraint tr_gnb_sppu_ind_edetl_F1 
				references tr_gnb_sppu_ind( ind_ix ),  
  ind_edetl_ix	number(18,0) constraint tr_gnb_sppu_ind_edetl_PK primary key,
  co_ix		number(18,0) not null constraint tr_gnb_sppu_ind_edetl_F2				
				references df_co( co_ix ),  
  item_ix		number(18,0) not null constraint tr_gnb_sppu_ind_edetl_F3 
				references df_item( item_ix ),
  qnty01		number(18,4),
  qnty02		number(18,4),
  qnty03		number(18,4),
  qnty04		number(18,4),
  qnty05		number(18,4),
  qnty06		number(18,4),
  tot_qnty		number(18,4),	
  list_rt		number(14,2),
  disc_perc		number(6,2),
  net_rt		number(18,6),
  amt			number(14,2),
  valid_upto_dt01 date,
  valid_upto_dt02 date,
  valid_upto_dt03 date,
  valid_upto_dt04 date,
  valid_upto_dt05 date,
  valid_upto_dt06 date,
  item_sl	char(6),
  grp_cd	char(4),
  qnty07		number(18,4),
  qnty08		number(18,4),
  qnty09		number(18,4),
  qnty10		number(18,4),
  qnty11		number(18,4),
  qnty12		number(18,4),
  valid_upto_dt07 date,
  valid_upto_dt08 date,
  valid_upto_dt09 date,
  valid_upto_dt10 date,
  valid_upto_dt11 date,
  valid_upto_dt12 date,
  valid_upto_dt13 date
)
;
create index tr_gnb_sppu_ind_edetl_I1 on tr_gnb_sppu_ind_edetl( ind_ix )
;
grant all on tr_gnb_sppu_ind_edetl to min_user
;


create table tr_gnb_sppu_ind_detl
( ind_ix		number(18,0) constraint tr_gnb_sppu_ind_detl_F1
				references tr_gnb_sppu_ind( ind_ix ),
  ind_edetl_ix	number(18,0) constraint tr_gnb_sppu_ind_detl_F2
				references tr_gnb_sppu_ind_edetl( ind_edetl_ix ),
  ind_detl_ix	number(18,0) constraint tr_gnb_sppu_ind_detl_PK primary key,
  slno		number(18,0), 
  co_ix		number(18,0) not null constraint tr_gnb_sppu_ind_detl_F3				
				references df_co( co_ix ),  
  item_ix		number(18,0) not null constraint tr_gnb_sppu_ind_detl_F4
				references df_item( item_ix ),
  schd_no		number(2,0),
  qnty		number(18,4),
  net_rt		number(18,6),
  amt			number(14,2),
  valid_upto_dt	date,
  item_sl		char(6)
)
;
create index tr_gnb_sppu_ind_detl_I1 on tr_gnb_sppu_ind_detl( ind_ix )
;
grant all on tr_gnb_sppu_ind_detl to min_user
;


create table tr_gnb_sppu_lpur
( min_uid	number default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  lpur_ix	number(18,0) constraint tr_gnb_sppu_lpur_PK primary key,
  co_ix	number(18,0) constraint tr_gnb_sppu_lpur_F1 
				references df_co( co_ix ),  
  ref_no	varchar2(15),
  bl_pass_dt	date,
  rcv_dt	date,
  supp_ix	number(18,0) constraint tr_gnb_sppu_lpur_F2
  				references df_gnb_supp( supp_ix ),
  supp_chal_no	varchar2(25),
  supp_chal_dt	date,
  supp_bl_no	varchar2(25),
  supp_bl_dt	date,
  cash_supp_name	varchar2(50),
  cash_supp_add	varchar2(200),
  pb_ix		number(18,0)  constraint tr_gnb_sppu_lpur_F3
					  references df_pb( pb_ix ),
  ac_ix_purc	number(18,0)  constraint tr_gnb_sppu_lpur_F4
                                references df_ac( ac_ix ),
  fa_ix		number(18,0)  constraint tr_gnb_sppu_lpur_F5
                                references tr_fa( fa_ix ),
  stax_ix		number(18,0)  constraint tr_gnb_sppu_lpur_F6
					  references df_gnb_stax( stax_ix ),
  matl_val		number(14,2),  
  adj_desc1		varchar2(50),
  adj_amt1	      number(14,2),
  adj_desc2		varchar2(50),
  adj_amt2		number(14,2),
  adj_desc3		varchar2(50),
  adj_amt3		number(14,2), 
  adj_desc4		varchar2(50),
  adj_amt4		number(14,2), 
  ptax_amt        number(14,2),  
  supp_tot_amt	number(14,2),  
  narration		varchar2(2000),
  notes		varchar2(500),
  mf_ix		number(18,0)  constraint tr_gnb_sppu_lpur_F7
                                references df_gnb_mf( mf_ix ),
  bill_value	number(14,2),
  hand_amt		number(14,2),
  hand_perc		number(6,2),
  godown_ix		 number(18,0)
)
;
grant all on tr_gnb_sppu_lpur to min_user
;

create table tr_gnb_sppu_lpur_detl
( lpur_ix		number(18,0) not null constraint tr_gnb_sppu_lpur_detl_F1 
				references tr_gnb_sppu_lpur( lpur_ix ),  
  lpur_detl_ix	number(18,0) constraint tr_gnb_sppu_lpur_detl_PK primary key,
  slno		number(18,0), 
  item_ix		number(18,0) constraint tr_gnb_sppu_lpur_detl_F2 
				references df_item( item_ix ),
  qnty		number(18,4),
  net_rt		number(14,2),
  matl_val		number(14,2),
  apportion_amt	number(14,2), 
  cost_amt		number(14,2),
  itld_ix		number(18,0),
  rjob_ix		number(18,0) constraint tr_gnb_sppu_lpur_detl_F3 
				references df_gnb_rjob( rjob_ix ),
  cost_rt			number(14,2),
  rjob_req_ix		number(18,0),
  req_msg			varchar2(100),
  iss_dtm			date
)
;
create index tr_gnb_sppu_lpur_detl_I1 on tr_gnb_sppu_lpur_detl( lpur_ix )
;
create index tr_gnb_sppu_lpur_detl_I2 on tr_gnb_sppu_lpur_detl( rjob_ix )
;
alter table tr_gnb_sppu_lpur_detl add
	constraint tr_gnb_sppu_lpur_detl_f4
	foreign key ( rjob_req_ix ) 
	references tr_gnb_rjob_req( rjob_req_ix )
;
create index tr_gnb_sppu_lpur_detl_i3 on min.tr_gnb_sppu_lpur_detl( rjob_req_ix )
; 

grant all on tr_gnb_sppu_lpur_detl to min_user
;


create table tr_gnb_sppu_purc
( min_uid	number default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  purc_ix	number(18,0) constraint tr_gnb_sppu_purc_PK primary key,
  co_ix		number(18,0) constraint tr_gnb_sppu_purc_F1 
				references df_co( co_ix ),  
  ref_no		varchar2(15),
  inv_dt		date,
  rcv_dt		date,
  ind_ix		constraint tr_gnb_sppu_purc_F2
            references tr_gnb_sppu_ind( ind_ix ),
  supp_ix			number(18,0) constraint tr_gnb_sppu_purc_F3
						references df_gnb_supp( supp_ix ),
  stax_ix			number(18,0)  constraint tr_gnb_sppu_purc_F7
						references df_gnb_stax( stax_ix ),
  matl_val			number(14,2),
  inv_value			number(14,2),  
  hand_perc			number(6,2),  
  hand_amt        number(14,2),
  notes				varchar2(500),
  frgt_amt			number(14,2),
  godown_ix			number(18,0),
  ac_ix_purc		number(18,0) constraint tr_gnb_sppu_purc_f8 
						references df_ac( ac_ix )
)
;
grant all on tr_gnb_sppu_purc to min_user
;


create table tr_gnb_sppu_purc_detl
( purc_ix			number(18,0) not null constraint tr_gnb_sppu_purc_detl_F1 
						references tr_gnb_sppu_purc( purc_ix ),  
  purc_detl_ix		number(18,0) constraint tr_gnb_sppu_purc_detl_PK primary key,
  slno				number(18,0), 
  supp_chal_no		varchar2(15),
  supp_chal_dt		date,
  item_ix			number(18,0) not null constraint tr_gnb_sppu_purc_detl_F2 
						references df_item( item_ix ),
  qnty				number(18,4),
  matl_val			number(14,2),
  cost_amt			number(14,2),
  cost_rt			number(14,2),
  itld_ix			number(18,0),
  ind_ix				number(18,0),
  schd_no			number(2,0),
  list_rt 			number(16, 2),
  disc_perc 		number(16, 2)
)
;
create index tr_gnb_sppu_purc_detl_I1 on tr_gnb_sppu_purc_detl( purc_ix )
;
grant all on tr_gnb_sppu_purc_detl to min_user
;

create table tr_gnb_sppu_spr
( min_uid	number default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  spr_ix		number(18,0) constraint tr_gnb_sppu_spr_PK primary key,
  co_ix		number(18,0) constraint tr_gnb_sppu_spr_F1 
				references df_co( co_ix ),  
  ref_no		varchar2(15),
  doc_dt		date,
  pb_ix		number(18,0)  constraint tr_gnb_sppu_spr_F2
				references df_pb( pb_ix ),
  ac_ix_purc	number(18,0)  constraint tr_gnb_sppu_spr_F3
               references df_ac( ac_ix ),
  fa_ix			number(18,0)  constraint tr_gnb_sppu_spr_F4
               references tr_fa( fa_ix ),
  stax_ix		number(18,0)  constraint tr_gnb_sppu_spr_F5
					references df_gnb_stax( stax_ix ),
  supp_ix		number(18,0) constraint tr_gnb_sppu_spr_F6
					references df_gnb_supp( supp_ix ),
  narration		varchar2(2000),
  notes			varchar2(500),
  doc_value		number(14,2),
  supp_spr_dt	date
)
;
grant all on tr_gnb_sppu_spr to min_user
;

create table tr_gnb_sppu_spr_detl
( spr_ix			number(18,0) not null constraint tr_gnb_sppu_spr_detl_F1 
					references tr_gnb_sppu_spr( spr_ix ),  
  spr_detl_ix	number(18,0) constraint tr_gnb_sppu_spr_detl_PK primary key,
  slno			number(18,0), 
  purc_ix		number(18,0) 
					constraint tr_gnb_sppu_spr_detl_F2 
					references tr_gnb_sppu_purc( purc_ix ),
  spr_no			varchar2(15),
  spr_dt			date
)
;
grant all on tr_gnb_sppu_spr_detl to min_user
;
create unique index tr_gnb_sppu_spr_detl_I1 on tr_gnb_sppu_spr_detl( purc_ix )
;
create index tr_gnb_sppu_spr_detl_I2 on tr_gnb_sppu_spr_detl( spr_ix )
;

create table xf_import_txt_data
(
	inp_text	varchar2(2000),
	slno		number(18,0)
)
;
grant all on xf_import_txt_data to min_user
;


create table tr_gnb_dcn1
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  dcn1_ix		number(18,0) constraint tr_gnb_dcn1_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_dcn1_F1 
					references df_co( co_ix ),
  doc_type		varchar2(15),  
  ref_no			varchar2(15),
  doc_dt			date,
  rcv_dt			date,
  ac_ix			number(18,0)  constraint tr_gnb_dcn1_F2
  					references df_ac( ac_ix ),
  ac_ix_p_s		number(18,0)  constraint tr_gnb_dcn1_F3
               	           references df_ac( ac_ix ),
  pb_ix			number(18,0)  constraint tr_gnb_dcn1_F4
					references df_pb( pb_ix ),
  fa_ix			number(18,0)  constraint tr_gnb_dcn1_F5
                  	        references tr_fa( fa_ix ),
  stax_ix		number(18,0)  constraint tr_gnb_dcn1_F6
					  				  references df_gnb_stax( stax_ix ),
  adj_id			number(18,0),
  narration		varchar2(2000),
  notes			varchar2(500),
  doc_db_cr		char(1),  
  doc_value		number(14,2),
  p_s_db_cr		char(1),  
  matl_val		number(14,2),
  cost_adj		number(14,2),	 
  purc_ix		number(18,0)  constraint tr_gnb_dcn1_F7
  					references tr_gnb_sppu_purc( purc_ix ),	
  spch_ix		number(18,0)  constraint tr_gnb_dcn1_F8
					references tr_gnb_spch( spch_ix ),
  spbl_ix		number(18,0)  constraint tr_gnb_dcn1_F9
					references tr_gnb_spbl( spbl_ix ),
  lpur_ix		number(18,0)  constraint tr_gnb_dcn1_F10
  					references tr_gnb_sppu_lpur( lpur_ix ),
  godown_ix		 number(18,0)
)
;
grant all on tr_gnb_dcn1 to min_user
;

create table tr_gnb_dcn1_cdetl
( dcn1_ix			number(18,0) not null constraint tr_gnb_dcn1_cdetl_F1 
						references tr_gnb_dcn1( dcn1_ix ),  
  dcn1_cdetl_ix	number(18,0) constraint tr_gnb_dcn1_cdetl_PK primary key,
  slno				number(18,0), 
  leg					varchar2(50),
  db_cr				char(1),  
  amt	   			number(14,2),
  ac_ix				number(18,0)  constraint tr_gnb_dcn1_cdetl_F2
               	references df_ac( ac_ix )
)
;
create index tr_gnb_dcn1_cdetl_I1 on tr_gnb_dcn1_cdetl( dcn1_ix )
;
grant all on tr_gnb_dcn1_cdetl to min_user
;

create table tr_gnb_dcn1_idetl
( dcn1_ix			number(18,0) not null constraint tr_gnb_dcn1_idetl_F1 
						references tr_gnb_dcn1( dcn1_ix ),  
  dcn1_idetl_ix	number(18,0) constraint tr_gnb_dcn1_idetl_PK primary key,
  slno				number(18,0), 
  item_ix			number(18,0) constraint tr_gnb_dcn1_idetl_F2 
						references df_item( item_ix ),
  rec_iss			char(1),  
  qnty				number(18,4),
  net_rt				number(14,2),
  matl_val			number(14,2),
  cost_amt			number(14,2),
  cost_rt			number(14,2),
  itld_ix			number(18,0) 
)
;
create index tr_gnb_dcn1_idetl_I1 on tr_gnb_dcn1_idetl( dcn1_ix )
;
grant all on tr_gnb_dcn1_idetl to min_user
;

create view vdf_gnb_dcn1_type
as
select 
	(10) slno,
	'D/N Shortage'	type_title,
	'SHRT' type_cd,
	'' defa_col_db_cr,
   'I' defa_rec_iss,
	'purc_ix' active_ref,
	'min.df_gnb_supp' party_table,
	'Y' cost_req,
	'min.tr_gnb_sppu_purc_detl' rt_table,
	'cost_rt' rt_col
	from min.df_co
union
select 
	(15) slno,
	'D/N Local Purchase Return'	type_title,
	'LPRN' type_cd,
	'D' defa_col_db_cr,
   'I' defa_rec_iss,
	'lpur_ix' active_ref,
	'min.df_gnb_supp' party_table,
	'Y' cost_req,
	'min.tr_gnb_sppu_lpur_detl' rt_table,
	'cost_rt' rt_col
from min.df_co
union
select
	(20) slno,
	'C/N Sales Returns'	type_title,
	'SLRN' type_cd,
	'DDDDCDDD' defa_col_db_cr,
   'R' defa_rec_iss,
	'spbl_ix' active_ref,
	'min.df_gnb_cust' party_table,
	'Y' cost_req,
	'min.tr_gnb_spbl_detl' rt_table,
	'net_rt' rt_col
	from min.df_co
union
select
	(30) slno,
	'Stores Returns'	type_title,
	'STRN' type_cd,
	'' defa_col_db_cr,
   'R' defa_rec_iss,
	'spch_ix' active_ref,
	'min.df_gnb_cust' party_table,
	'Y' cost_req,
	'min.tr_gnb_spchbl_detl' rt_table,
	'net_rt' rt_col
from min.df_co
union
select
	(40) slno,
	'Stock Adjustment'	type_title,
	'STKAD' type_cd,
	'' defa_col_db_cr,
   '' defa_rec_iss,
	'' active_ref,
	'' party_table,
	'Y' cost_req,
	'' rt_table,
	'' rt_col
	from min.df_co
;
			
grant select on vdf_gnb_dcn1_type to min_user
;
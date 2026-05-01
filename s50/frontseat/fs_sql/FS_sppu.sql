////drop view min.vdf_gnb_dcn1_type
////;
////drop table min.tr_gnb_dcn1_idetl
////;
////drop table min.tr_gnb_dcn1_cdetl
////;
////drop table min.tr_gnb_dcn1
////;
////drop table min.xf_import_txt_data
////;
////drop table min.tr_gnb_sppu_spr_detl
////;
////drop table min.tr_gnb_sppu_spr
////;
////drop table min.tr_gnb_sppu_purc_detl
////;
////drop table min.tr_gnb_sppu_purc
////;
////drop table min.tr_gnb_sppu_lpur_detl
////;
////drop table min.tr_gnb_sppu_lpur
////;
////drop table min.tr_gnb_sppu_ind_detl
////;
////drop table min.tr_gnb_sppu_ind_edetl
////;
////drop table min.tr_gnb_sppu_ind
////;
////drop table min.df_gnb_sppu_schd
////;
////drop table min.df_gnb_supp_co
////;
////drop table min.df_gnb_supp
////;
////drop table min.df_gnb_item_sl
////;
////drop table min.df_gnb_item_disc_cd
////;
//////drop table min.df_gnb_mf
////;
////
create table min.df_gnb_mf
( min_uid	varchar(50)        default current user,
  min_udt   date          DEFAULT current date,
  min_mid   varchar(50),
  min_stat  varchar(50),
  notes     varchar(500),
  mf_ix	   numeric(18,0)  primary key,
  mf_cd  	char(15)      ,
  mf_title	varchar(50) not null,
  is_principal   	char(1) not null  
                               check( is_principal in ('Y','N')),
  sppu_lpur_ac_ix	numeric(18,0)  
                                references min.df_ac( ac_ix ),
  spbl_ac_ix_c		numeric(18,0)  
                                references min.df_ac( ac_ix ),
  spbl_ac_ix_d		numeric(18,0)  
                                references min.df_ac( ac_ix ),
  spbl_ac_ix_g		numeric(18,0)  
                                references min.df_ac( ac_ix ),
  vhbl_fa_post_id_purc				varchar(50),
  vhbl_fa_post_id_sale				varchar(50),
  vhbl_ac_ix_purc numeric(18,0) 	
											references min.df_ac( ac_ix )
)
;
grant all on min.df_gnb_mf to min_user
;


create table min.df_gnb_item_disc_cd
( min_uid	varchar(50)        default current user,
  min_udt    date          DEFAULT current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  item_disc_cd_ix numeric(18,0)  primary key,
  from_dt	 date,
  disc_perc	 numeric(6,2),
  disc_cd	 char(4)
)	
;
grant all on min.df_gnb_item_disc_cd to min_user
;

create table min.df_gnb_item_sl
( min_uid	varchar(50)        default current user,
  min_udt    date          DEFAULT current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  item_sl_ix numeric(18,0)   primary key,
  from_dt	 date,	
  item_ix		numeric(18,0) not null 
				references min.df_item( item_ix ),
  item_sl	 char(6),
  grp_cd	 char(4)		
)
;
grant all on min.df_gnb_item_sl to min_user
;

create table min.df_gnb_supp
( min_uid	varchar(50)        default current user,
  min_udt    date          DEFAULT current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  notes      varchar(500),
  supp_ix    numeric(18,0)   primary key,
  supp_cd    char(15)      ,
  supp_title varchar(50)  not null,
  address    varchar(200),
  stax_no    varchar(200),
  supp_type  varchar(10),
  ac_ix      numeric(18,0)  not null 
                                references min.df_ac( ac_ix ),
  stax_ix    numeric(18,0)  
                                references min.df_gnb_stax( stax_ix ),
  rc_no 		varchar(50) 	
)
;
grant all on min.df_gnb_supp to min_user
;

create table min.df_gnb_supp_co
( min_uid	varchar(50)        default current user,
  min_udt    date          DEFAULT current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  notes      varchar(500),
  supp_co_ix numeric(18,0)   primary key,
  co_ix	numeric(18,0) not null 
				references min.df_co( co_ix ),  
  supp_ix	numeric(18,0) not null 
				references min.df_gnb_supp( supp_ix ),
  dealer_cd	char(10)
)
;
grant all on min.df_gnb_supp_co to min_user
;
create unique index df_gnb_supp_co_I1 on min.df_gnb_supp_co( co_ix )
;

create table min.df_gnb_sppu_schd
( min_uid	varchar(50)	default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  schd_ix	numeric(18,0)  primary key,
  from_ind_dt	date,
  ind_type	varchar(15),
  sl_no	numeric(2,0),
  from_dt	date,
  upto_dt	date,
  notes	varchar(500),
  valid_days	numeric(5,0)
)
;
grant all on min.df_gnb_sppu_schd to min_user
;


create table min.tr_gnb_sppu_ind
( min_uid	varchar(50)	default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  ind_ix	numeric(18,0)  primary key,
  co_ix	numeric(18,0) not null 
				references min.df_co( co_ix ),  
  ind_type	varchar(15), 
  ind_no	varchar(20),
  ind_dt	date,
  supp_ix	numeric(18,0) not null 
				references min.df_gnb_supp( supp_ix ),
  veh_owner		varchar(50),
  veh_no		varchar(50),
  chassis_no	varchar(50),
  engine_no		varchar(50),
  model		varchar(50),
  trans_mode	varchar(50)
)  	
;
grant all on min.tr_gnb_sppu_ind to min_user
;


create table min.tr_gnb_sppu_ind_edetl
( min_uid	varchar(50)        default current user,
  min_udt    date          DEFAULT current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  ind_ix		numeric(18,0) not null  
				references min.tr_gnb_sppu_ind( ind_ix ),  
  ind_edetl_ix	numeric(18,0)  primary key,
  co_ix		numeric(18,0) not null 				
				references min.df_co( co_ix ),  
  item_ix		numeric(18,0) not null 
				references min.df_item( item_ix ),
  qnty01		numeric(18,4),
  qnty02		numeric(18,4),
  qnty03		numeric(18,4),
  qnty04		numeric(18,4),
  qnty05		numeric(18,4),
  qnty06		numeric(18,4),
  tot_qnty		numeric(18,4),	
  list_rt		numeric(14,2),
  disc_perc		numeric(6,2),
  net_rt		numeric(18,6),
  amt			numeric(14,2),
  valid_upto_dt01 date,
  valid_upto_dt02 date,
  valid_upto_dt03 date,
  valid_upto_dt04 date,
  valid_upto_dt05 date,
  valid_upto_dt06 date,
  item_sl	char(6),
  grp_cd	char(4),
  qnty07		numeric(18,4),
  qnty08		numeric(18,4),
  qnty09		numeric(18,4),
  qnty10		numeric(18,4),
  qnty11		numeric(18,4),
  qnty12		numeric(18,4),
  valid_upto_dt07 date,
  valid_upto_dt08 date,
  valid_upto_dt09 date,
  valid_upto_dt10 date,
  valid_upto_dt11 date,
  valid_upto_dt12 date
)
;
create index tr_gnb_sppu_ind_edetl_I1 on min.tr_gnb_sppu_ind_edetl( ind_ix )
;
grant all on min.tr_gnb_sppu_ind_edetl to min_user
;


create table min.tr_gnb_sppu_ind_detl
( ind_ix		numeric(18,0) 
				references min.tr_gnb_sppu_ind( ind_ix ),
  ind_edetl_ix	numeric(18,0) 
				references min.tr_gnb_sppu_ind_edetl( ind_edetl_ix ),
  ind_detl_ix	numeric(18,0)  primary key,
  slno		numeric(18,0), 
  co_ix		numeric(18,0) not null 				
				references min.df_co( co_ix ),  
  item_ix		numeric(18,0) not null 
				references min.df_item( item_ix ),
  schd_no		numeric(2,0),
  qnty		numeric(18,4),
  net_rt		numeric(18,6),
  amt			numeric(14,2),
  valid_upto_dt	date,
  item_sl		char(6)
)
;
create index tr_gnb_sppu_ind_detl_I1 on min.tr_gnb_sppu_ind_detl( ind_ix )
;
grant all on min.tr_gnb_sppu_ind_detl to min_user
;


create table min.tr_gnb_sppu_lpur
( min_uid	varchar(50) default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  lpur_ix	numeric(18,0)  primary key,
  co_ix	numeric(18,0)  
				references min.df_co( co_ix ),  
  ref_no	varchar(15),
  bl_pass_dt	date,
  rcv_dt	date,
  supp_ix	numeric(18,0) 
  				references min.df_gnb_supp( supp_ix ),
  supp_chal_no	varchar(25),
  supp_chal_dt	date,
  supp_bl_no	varchar(25),
  supp_bl_dt	date,
  cash_supp_name	varchar(50),
  cash_supp_add	varchar(200),
  pb_ix		numeric(18,0)  
					  references min.df_pb( pb_ix ),
  ac_ix_purc	numeric(18,0)  
                                references min.df_ac( ac_ix ),
  fa_ix		numeric(18,0)  
                                references min.tr_fa( fa_ix ),
  stax_ix		numeric(18,0)  
					  references min.df_gnb_stax( stax_ix ),
  matl_val		numeric(14,2),  
  adj_desc1		varchar(50),
  adj_amt1	      numeric(14,2),
  adj_desc2		varchar(50),
  adj_amt2		numeric(14,2),
  adj_desc3		varchar(50),
  adj_amt3		numeric(14,2), 
  adj_desc4		varchar(50),
  adj_amt4		numeric(14,2), 
  ptax_amt        numeric(14,2),  
  supp_tot_amt	numeric(14,2),  
  narration		varchar(2000),
  notes		varchar(500),
  mf_ix		numeric(18,0)  
                                references min.df_gnb_mf( mf_ix ),
  bill_value	numeric(14,2),
  hand_amt		numeric(14,2),
  hand_perc		numeric(6,2),
  godown_ix		 numeric(18,0)
)
;
grant all on min.tr_gnb_sppu_lpur to min_user
;

create table min.tr_gnb_sppu_lpur_detl
( lpur_ix		numeric(18,0) not null  
				references min.tr_gnb_sppu_lpur( lpur_ix ),  
  lpur_detl_ix	numeric(18,0)  primary key,
  slno		numeric(18,0), 
  item_ix		numeric(18,0) 
				references min.df_item( item_ix ),
  qnty		numeric(18,4),
  net_rt		numeric(14,2),
  matl_val		numeric(14,2),
  apportion_amt	numeric(14,2), 
  cost_amt		numeric(14,2),
  itld_ix		numeric(18,0),
  rjob_ix		numeric(18,0) 
				references min.df_gnb_rjob( rjob_ix ),
  cost_rt			numeric(14,2),
  rjob_req_ix		numeric(18,0),
  req_msg			varchar(100),
  iss_dtm			datetime
)
;
create index tr_gnb_sppu_lpur_detl_I1 on min.tr_gnb_sppu_lpur_detl( lpur_ix )
;
create index tr_gnb_sppu_lpur_detl_I2 on min.tr_gnb_sppu_lpur_detl( rjob_ix )
;
alter table min.tr_gnb_sppu_lpur_detl add	
	foreign key ( rjob_req_ix ) 
	references min.tr_gnb_rjob_req( rjob_req_ix )
;
create index tr_gnb_sppu_lpur_detl_i3 on min.tr_gnb_sppu_lpur_detl( rjob_req_ix )
; 

grant all on min.tr_gnb_sppu_lpur_detl to min_user
;


create table min.tr_gnb_sppu_purc
( min_uid	varchar(50) default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  purc_ix	numeric(18,0)  primary key,
  co_ix		numeric(18,0)  
				references min.df_co( co_ix ),  
  ref_no		varchar(15),
  inv_dt		date,
  rcv_dt		date,
  ind_ix		numeric(18,0)
            references min.tr_gnb_sppu_ind( ind_ix ),
  supp_ix			numeric(18,0) 
						references min.df_gnb_supp( supp_ix ),
  stax_ix			numeric(18,0)  
						references min.df_gnb_stax( stax_ix ),
  matl_val			numeric(14,2),
  inv_value			numeric(14,2),  
  hand_perc			numeric(6,2),  
  hand_amt        numeric(14,2),
  notes				varchar(500),
  frgt_amt			numeric(14,2),
  godown_ix			numeric(18,0),
  ac_ix_purc		numeric(18,0) 
						references min.df_ac( ac_ix )
)
;
grant all on min.tr_gnb_sppu_purc to min_user
;


create table min.tr_gnb_sppu_purc_detl
( purc_ix			numeric(18,0) not null 
						references min.tr_gnb_sppu_purc( purc_ix ),  
  purc_detl_ix		numeric(18,0)  primary key,
  slno				numeric(18,0), 
  supp_chal_no		varchar(15),
  supp_chal_dt		date,
  item_ix			numeric(18,0) not null  
						references min.df_item( item_ix ),
  qnty				numeric(18,4),
  matl_val			numeric(14,2),
  cost_amt			numeric(14,2),
  cost_rt			numeric(14,2),
  itld_ix			numeric(18,0),
  ind_ix				numeric(18,0),
  schd_no			numeric(2,0),
  list_rt 			numeric(16, 2),
  disc_perc 		numeric(16, 2)
)
;
create index tr_gnb_sppu_purc_detl_I1 on min.tr_gnb_sppu_purc_detl( purc_ix )
;
grant all on min.tr_gnb_sppu_purc_detl to min_user
;

create table min.tr_gnb_sppu_spr
( min_uid	varchar(50) default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  spr_ix		numeric(18,0)  primary key,
  co_ix		numeric(18,0) 
				references min.df_co( co_ix ),  
  ref_no		varchar(15),
  doc_dt		date,
  pb_ix		numeric(18,0)  
				references min.df_pb( pb_ix ),
  ac_ix_purc	numeric(18,0)  
               references min.df_ac( ac_ix ),
  fa_ix			numeric(18,0)  
               references min.tr_fa( fa_ix ),
  stax_ix		numeric(18,0)  
					references min.df_gnb_stax( stax_ix ),
  supp_ix		numeric(18,0) 
					references min.df_gnb_supp( supp_ix ),
  narration		varchar(2000),
  notes			varchar(500),
  doc_value		numeric(14,2),
  supp_spr_dt	date
)
;
grant all on min.tr_gnb_sppu_spr to min_user
;

create table min.tr_gnb_sppu_spr_detl
( spr_ix			numeric(18,0) not null 
					references min.tr_gnb_sppu_spr( spr_ix ),  
  spr_detl_ix	numeric(18,0) primary key,
  slno			numeric(18,0), 
  purc_ix		numeric(18,0) 
					
					references min.tr_gnb_sppu_purc( purc_ix ),
  spr_no			varchar(15),
  spr_dt			date
)
;
grant all on min.tr_gnb_sppu_spr_detl to min_user
;
create unique index tr_gnb_sppu_spr_detl_I1 on min.tr_gnb_sppu_spr_detl( purc_ix )
;
create index tr_gnb_sppu_spr_detl_I2 on min.tr_gnb_sppu_spr_detl( spr_ix )
;

create table min.xf_import_txt_data
(
	inp_text	varchar(2000),
	slno		numeric(18,0)
)
;
grant all on min.xf_import_txt_data to min_user
;


create table min.tr_gnb_dcn1
( min_uid		varchar(50) default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  dcn1_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0)  
					references min.df_co( co_ix ),
  doc_type		varchar(15),  
  ref_no			varchar(15),
  doc_dt			date,
  rcv_dt			date,
  ac_ix			numeric(18,0)  
  					references min.df_ac( ac_ix ),
  ac_ix_p_s		numeric(18,0)  
               	           references min.df_ac( ac_ix ),
  pb_ix			numeric(18,0)  
					references min.df_pb( pb_ix ),
  fa_ix			numeric(18,0)  
                  	        references min.tr_fa( fa_ix ),
  stax_ix		numeric(18,0)  
					  				  references min.df_gnb_stax( stax_ix ),
  adj_id			numeric(18,0),
  narration		varchar(2000),
  notes			varchar(500),
  doc_db_cr		char(1),  
  doc_value		numeric(14,2),
  p_s_db_cr		char(1),  
  matl_val		numeric(14,2),
  cost_adj		numeric(14,2),	 
  purc_ix		numeric(18,0)  
  					references min.tr_gnb_sppu_purc( purc_ix ),	
  spch_ix		numeric(18,0)  
					references min.tr_gnb_spch( spch_ix ),
  spbl_ix		numeric(18,0)  
					references min.tr_gnb_spbl( spbl_ix ),
  lpur_ix		numeric(18,0)  
  					references min.tr_gnb_sppu_lpur( lpur_ix ),
  godown_ix		 numeric(18,0)
)
;
grant all on min.tr_gnb_dcn1 to min_user
;

create table min.tr_gnb_dcn1_cdetl
( dcn1_ix			numeric(18,0) not null  
						references min.tr_gnb_dcn1( dcn1_ix ),  
  dcn1_cdetl_ix	numeric(18,0) primary key,
  slno				numeric(18,0), 
  leg					varchar(50),
  db_cr				char(1),  
  amt	   			numeric(14,2),
  ac_ix				numeric(18,0)  
               	references min.df_ac( ac_ix )
)
;
create index tr_gnb_dcn1_cdetl_I1 on min.tr_gnb_dcn1_cdetl( dcn1_ix )
;
grant all on min.tr_gnb_dcn1_cdetl to min_user
;

create table min.tr_gnb_dcn1_idetl
( dcn1_ix			numeric(18,0) not null  
						references min.tr_gnb_dcn1( dcn1_ix ),  
  dcn1_idetl_ix	numeric(18,0)  primary key,
  slno				numeric(18,0), 
  item_ix			numeric(18,0) 
						references min.df_item( item_ix ),
  rec_iss			char(1),  
  qnty				numeric(18,4),
  net_rt				numeric(14,2),
  matl_val			numeric(14,2),
  cost_amt			numeric(14,2),
  cost_rt			numeric(14,2),
  itld_ix			numeric(18,0) 
)
;
create index tr_gnb_dcn1_idetl_I1 on min.tr_gnb_dcn1_idetl( dcn1_ix )
;
grant all on min.tr_gnb_dcn1_idetl to min_user
;

create view min.vdf_gnb_dcn1_type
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
			
grant select on min.vdf_gnb_dcn1_type to min_user
;
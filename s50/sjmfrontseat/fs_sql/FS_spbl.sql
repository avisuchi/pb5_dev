////drop table min.tr_gnb_spchbl_detl 
////;
////drop table min.tr_gnb_spch
////;
////drop table min.tr_gnb_spbl_detl
////;
////drop table min.tr_gnb_spbl
////;
////drop table min.tr_gnb_ord_detl
////;
////drop table min.tr_gnb_ord
////;
////drop table min.df_gnb_stax
////;
////drop table min.df_gnb_cust
////;
////drop table min.df_gnb_sp_rt
////;
////
create table min.df_gnb_stax
( min_uid    varchar(50)   default current user,
  min_udt    date          default current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  stax_ix    numeric(18,0)  ,
  stax_cd    varchar(15)     check( stax_cd = upper( stax_cd ) ),
  stax_title varchar(50)  not null,
  stax_rt    numeric(4,2),
  surc_rt    numeric(4,2),
  form_no    varchar(50),
  stax_type  varchar(10),
  stax_state char(2),
  stax_categ numeric(2,0),
  notes      varchar(500),
  stax_paid	 char(1),
  primary key (stax_ix)
)
;

grant all on min.df_gnb_stax to min_user
;



create table min.df_gnb_cust
( min_uid    varchar(50)        default current user,
  min_udt    date          default current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  cust_ix    numeric(18,0)  ,
  cust_cd    varchar(15)      ,
  cust_title varchar(50)  not null,
  address    varchar(200),
  area       varchar(15)   ,
  stax_no    varchar(200),
  cust_type  varchar(10)  ,
  sp_disc_rt numeric(6,2),
  sp_hnd_rt  numeric(6,2),
  hnd_title  varchar(50),
  ac_ix      numeric(18,0)  not null ,
  stax_ix    numeric(18,0)  ,
  notes      varchar(500),
  hnd_method char(1),
  primary key(cust_ix),
  foreign key ac_ix (ac_ix) references min.df_ac on delete restrict,
  foreign key stax_ix (stax_ix) references min.df_gnb_stax on delete restrict 
);
 	
grant all on min.df_gnb_cust to min_user
;


create table min.df_gnb_sp_rt
( min_uid    varchar(50)        default current user,
  min_udt    date          default current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  sp_rt_ix   numeric(18,0)  ,
  sp_rt_type varchar(15)   ,
  item_ix    numeric(18,0)  not null ,
  from_dt    date,
  sp_rate    numeric(10,2),
  mf_disc    numeric(6,2),
  notes      varchar(500),
  excise_rate			numeric(12,2),
  primary key (sp_rt_ix),
  foreign key item_ix (item_ix) references min.df_item on delete restrict
)
//-- create unique index here ??
create index sp_rt_from_dt on min.df_gnb_sp_rt( item_ix )
;
create unique index sp_rt_item_from_dt on min.df_gnb_sp_rt( item_ix,from_dt )
;


grant all on min.df_gnb_sp_rt to min_user
;

//--  create df_gnb_rjob before creating this table
//--
//--


create table min.tr_gnb_spch
( min_uid     varchar(50)   default current user,
  min_udt     date          default current date,
  min_mid     varchar(50),
  min_stat    varchar(50),
  spch_ix     numeric(18,0)  primary key,
  co_ix       numeric(18,0)  not null 
                               references min.df_co( co_ix ),
  site_ix     numeric(18,0)  ,
  ref_no      varchar(15),
  spch_date   date          not null,
  cust_ix     numeric(18,0)  not null 
			      				references min.df_gnb_cust( cust_ix ),
   ord_ix  	    numeric(18,0),
  gate_pass_no  varchar(50),
  gate_pass_dt  date,
  desp_thru     varchar(50),
  terms         varchar(50),
  desp_to       varchar(50),
  veh_no        varchar(20),
  sp_rt_type    varchar(20),
  spbl_ix       numeric(18,0),
  narration     varchar(2000),
  notes         varchar(500),
  rjob_ix       numeric(18,0) 
                               references min.df_gnb_rjob( rjob_ix ),
  godown_ix		 	numeric(18,0),
  mf_ix 				numeric(18,0) 
                               references min.df_gnb_mf( mf_ix ),
  chal_prf     	char(1),
  tot_item_value	numeric(12,2),
  freight_amt		numeric(12,2),
  excise_perc		numeric(6,2),
  chal_title		varchar(50),
  excise_title		varchar(50),
  iss_dtm			datetime,
  tot_yn 			varchar(10),
  tot_perc 			numeric(10,2)
)
;
//create index tr_gnb_spch_cust on min.tr_gnb_spch( cust_ix )
//;
grant all on min.tr_gnb_spch to min_user
;


create table min.tr_gnb_spchbl_detl
( spch_ix     numeric(18,0)  not null 
                            references min.tr_gnb_spch(spch_ix),
  spbl_detl_ix  numeric(18,0)  primary key,
  item_ix       numeric(18,0)  not null 
                              references min.df_item( item_ix ),
  ch_qnty	    numeric(18,4),
  rej_qnty       numeric(18,4),
  l_rate        numeric(12,2),
  disc_rate     numeric(6,2),
  mf_disc       numeric(6,2),
  mf_tx         numeric(6,2),
  mf_ci         numeric(6,2),
  hnd_rate      numeric(6,2),
  net_rt        numeric(12,2),
  amt	          numeric(12,2),
  itld_ix       numeric(18,0),
  slno          numeric(5,0),
  excise_rate	 numeric(12,2),
  rjob_req_ix		numeric(18,0) ,
  canc_qnty		numeric(18,4),
  req_msg		varchar(100),
  canc_reason		varchar(10),
  is_canc		char(1),
  iss_dtm 		datetime 
)
;
grant all on min.tr_gnb_spchbl_detl to min_user 
;
////Run it after creation rjob_req table
create index tr_gnb_spchbl_detl_i1 on min.tr_gnb_spchbl_detl( spch_ix )
;
alter table min.tr_gnb_spchbl_detl add	
	foreign key ( rjob_req_ix ) 
	references min.tr_gnb_rjob_req( rjob_req_ix )
;
create index tr_gnb_spchbl_rjob_req on min.tr_gnb_spchbl_detl( rjob_req_ix )
; 


create table min.tr_gnb_ord
( min_uid	varchar(50)	default current user,
  min_udt	date  	default current date	,
  min_mid	varchar(50),
  min_stat	varchar(50),
  ord_ix	numeric(18,0) primary key,
  co_ix	numeric(18,0) not null 
				references min.df_co( co_ix ),  
  ord_no  	varchar(50),
  ord_dt	   date,
  cust_ix 	numeric(18,0) not null 
				references min.df_gnb_cust( cust_ix ),
  their_ord_no	varchar(50),
  their_ord_dt date,
  transporter	varchar(250),
  doc_thru		varchar(250),
  valid_upto_dt date,
  mf_ix     	numeric(18,0) not null 
				references min.df_gnb_mf( mf_ix )
)  	
;
grant all on min.tr_gnb_ord to min_user
;

create table min.tr_gnb_ord_detl
( ord_ix		numeric(18,0) 
				references min.tr_gnb_ord( ord_ix ),
  ord_detl_ix	numeric(18,0) primary key,
  slno		numeric(18,0), 
  item_ix		numeric(18,0) not null 
				references min.df_item( item_ix ),
  qnty		numeric(18,4),
  notes		varchar(200)
)
;
grant all on min.tr_gnb_ord_detl to min_user
;
create table min.tr_gnb_spbl
( min_uid     varchar(50)        default current user,
  min_udt     date          default current date,
  min_mid     varchar(50),
  min_stat    varchar(50),
  spbl_ix     numeric(18,0)  primary key,
  co_ix       numeric(18,0)  not null 
                               references min.df_co( co_ix ),
  site_ix     numeric(18,0) ,
  spbl_no      varchar(15),
  spbl_date   date,
  cust_ix     numeric(18,0)  not null 
			      references min.df_gnb_cust( cust_ix ),
  ord_ix      numeric(18,0),
  ord_no      varchar(50),
  ord_dt      date,
  spch_ix     numeric(18,0)  
                              references min.tr_gnb_spch(spch_ix),
  challan_no      varchar(50),
  challan_dt      date,
  desp_thru       varchar(50),
  rr_no           varchar(50),
  rr_dt           date,
  job_ix          numeric(18,0),
  tot_item_value  numeric(12,2),
  sp_disc_rt	numeric(6,2),
  sp_disc_amt	numeric(12,2),
  sp_hnd_rt     numeric(6,2),
  sp_hnd_amt    numeric(12,2),
  cash_rt       numeric(6,2),
  cash_amt      numeric(12,2),
  stax_ix       numeric(18,0) 
                                references min.df_gnb_stax( stax_ix ),
  stax_rt	numeric(6,2),
  stax_amt	numeric(12,2),
  surc_rt	numeric(6,2),
  surc_amt	numeric(12,2),
  ro_amt	numeric(3,2),
  tot_spbl_inv  numeric(12,2),
  fa_ix         numeric(18,0)      
                                references min.tr_fa( fa_ix ) ,
  veh_no        varchar(20),
  sp_rt_type    varchar(20),
  narration     varchar(2000),
  notes         varchar(500),
  ac_ix_sale    numeric(18,0)      
                                  references min.df_ac( ac_ix ),
  mf_ix 			numeric(18,0)  		
                                  references min.df_gnb_mf( mf_ix ),
  doc_type      char(1),
  hnd_method 		char(1),
  freight_amt		numeric(12,2),
  excise_amt		numeric(12,2),
  excise_perc		numeric(6,2),
  excise_title		varchar(50),
  tot_perc 			numeric(10,2),
  t_o_t_amt 		numeric(10,2)
)
;
grant all on min.tr_gnb_spbl to min_user
;

create table min.tr_gnb_spbl_detl
( spbl_ix     numeric(18,0)  not null,
  spbl_detl_ix  numeric(18,0) primary key,
  spch_ix     numeric(18,0)  
                              references min.tr_gnb_spch(spch_ix),
  item_ix       numeric(18,0)  not null 
                              references min.df_item( item_ix ),
  ch_qnty	    numeric(18,4),
  rej_qnty      numeric(18,4),
  bl_qnty       numeric(18,4),
  net_rt        numeric(12,2),
  amt	        numeric(12,2),
  slno          numeric(5,0),
  itld_ix		 numeric(18,0),
  excise_rate	 numeric(12,2) )
;
grant all on min.tr_gnb_spbl_detl to min_user 
;
create index spbl_detl_itld_ix on min.tr_gnb_spbl_detl(itld_ix);
create index spbl_ix_detl on min.tr_gnb_spbl_detl(spbl_ix);

drop table min.df_gnb_target
;
create table min.df_gnb_target
( min_uid    varchar(50)   default current user,
  min_udt    date          default current date,
  min_mid    varchar(50),
  min_stat   varchar(50),
  target_ix    numeric(18,0)   primary key,
  co_ix        numeric(18,0)  not null 
                             references min.df_co( co_ix ),
  ac_ix        numeric(18,0)  not null 
                             references min.df_ac( ac_ix ),
  
  mf_ix        numeric(18,0)  not null 
                             references min.df_gnb_mf( mf_ix ),
  from_dt    date,
  to_dt    date,
  target_amt numeric(9,2)
)
;
create unique index df_gnb_target_i1 on min.df_gnb_target(ac_ix, mf_ix, from_dt, to_dt)
;
grant all on min.df_gnb_target to min_user
;

drop table min.r$_co_month
;
create table min.r$_co_month
(
	session_id	numeric(18,0),
	co_ix			numeric(18,0),
	month_id		char(6),
	amt			numeric(14,2)
)
;
grant all on min.r$_co_month to min_user
;
//
//drop table min.r$_cowise_spbl_gp
//;
//create table min.r$_cowise_spbl_gp
//(	session_id				numeric(18,0),
//	co_ix						numeric(12,0),
//	mf_ix						numeric(12,0),
//	yr_col					numeric(2,0),
//	rpt_month				char(6),
//	row_title				varchar(50),
//	row_type					numeric(2,0),
//	row_subtype				numeric(2,0),
//	amt						numeric(14,2)
//)
//;
//grant all on min.r$_cowise_spbl_gp to min_user
//;
//
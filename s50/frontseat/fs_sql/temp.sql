drop table min.tr_gnb_spbl_detl
;
drop table min.tr_gnb_spbl
;
drop table min.tr_gnb_ord_detl
;
drop table min.tr_gnb_ord
;

create table min.tr_gnb_ord
( min_uid	numeric	default current user,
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
( min_uid     numeric        default current user,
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
( spbl_ix     numeric(18,0)  not null 
                              references min.tr_gnb_spbl( spbl_ix ),
  spbl_detl_ix  numeric(18,0) primary key,
  item_ix       numeric(18,0)  not null 
                              references min.df_item( item_ix ),
  ch_qnty	    numeric(18,4),
  rej_qnty      numeric(18,4),
  bl_qnty       numeric(18,4),
  net_rt        numeric(12,2),
  amt	        numeric(12,2),
  slno          numeric(5,0),
  itld_ix		 numeric(18,0) 
										references min.ti_itld(itld_ix),
  excise_rate	 numeric(12,2) )
;
grant all on min.tr_gnb_spbl_detl to min_user 
;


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

drop table r$_co_month
;
create table r$_co_month
(
	session_id	numeric(18,0),
	co_ix			numeric(18,0),
	month_id		char(6),
	amt			numeric(14,2)
)
;
grant all on r$_co_month to min_user
;

drop table min.r$_cowise_spbl_gp
;
create table min.r$_cowise_spbl_gp
(	session_id				numeric(12,0),
	co_ix						numeric(12,0),
	mf_ix						numeric(12,0),
	yr_col					numeric(2,0),
	rpt_month				char(6),
	row_title				varchar(50),
	row_type					numeric(2,0),
	row_subtype				numeric(2,0),
	amt						numeric(14,2)
)
;
grant all on min.r$_cowise_spbl_gp to min_user
;


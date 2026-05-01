--drop table df_gnb_stax
/
drop table log_df_gnb_stax
/
create table df_gnb_stax
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  stax_ix    number(18,0)  constraint df_gnb_stax_PK primary key,
  stax_cd    char(15)      constraint gnb_stax_cd_upper_case
                              check( stax_cd = upper( stax_cd ) ),
  stax_title varchar2(50)  not null,
  stax_rt    number(4,2),
  surc_rt    number(4,2),
  form_no    varchar2(50),
  stax_type  varchar2(10),
  stax_state char(2),
  stax_categ number(2,0),
  notes      varchar2(500),
  stax_paid	 char(1)
)
/
grant all on df_gnb_stax to min_user
/
create table log_df_gnb_stax
( min_mseq   number(18,0),
  min_uid    number,
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  stax_ix    number(18,0),
  stax_cd    char(15),
  stax_title varchar2(50),
  stax_rt    number(4,2),
  surc_rt    number(4,2),
  form_no    varchar2(50),
  stax_type  varchar2(10),
  stax_state char(2),
  stax_categ number(2,0),
  notes      varchar2(500)
)
/
create or replace trigger df_gnb_stax_aud 
after update or delete
on 
df_gnb_stax
for each row
begin
  insert into log_df_gnb_stax
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      stax_ix, stax_cd, stax_title, stax_rt, surc_rt, form_no,
       stax_type, stax_state, stax_categ, notes )  
values    
( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.stax_ix, :old.stax_cd, :old.stax_title, :old.stax_rt, :old.surc_rt, :old.form_no,
       :old.stax_type, :old.stax_state, :old.stax_categ, :old.notes );
end;
/
--
drop table df_gnb_cust
/
drop table log_df_gnb_cust
/
create table df_gnb_cust
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  cust_ix    number(18,0)  constraint df_gnb_cust_PK primary key,
  cust_cd    char(15)      constraint gnb_cust_cd_upper_case
                                check( cust_cd = upper( cust_cd ) ),
  cust_title varchar2(50)  not null,
  address    varchar2(200),
  area       varchar2(15)  constraint gnb_area_upper_case
                                check( area = upper( area ) ) ,
  stax_no    varchar2(200),
  cust_type  varchar2(10)  constraint gnb_cust_type
                               check (cust_type IN ('G','D','C')),
  sp_disc_rt number(6,2),
  sp_hnd_rt  number(6,2),
  hnd_title  varchar2(50),
  ac_ix      number(18,0)  not null constraint df_gnb_cust_F1
                                 references df_ac( ac_ix ),
  stax_ix    number(18,0)  constraint df_gnb_cust_F2
                                 references df_gnb_stax( stax_ix ),
  notes      varchar2(500),
  hnd_method char(1),
)
/
create index df_gnb_cust_I1 on df_gnb_cust( ac_ix )
/
grant all on df_gnb_cust to min_user
/
create table log_df_gnb_cust
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  cust_ix    number(18,0),
  cust_cd    char(15),
  cust_title varchar2(50),
  address    varchar2(200),
  area       varchar2(15),
  stax_no    varchar2(200),
  cust_type  varchar2(10),
  sp_disc_rt number(6,2),
  sp_hnd_rt  number(6,2),
  hnd_title varchar2(50),
  ac_ix      number(18,0),
  stax_ix    number(18,0),
  notes      varchar2(500)
)
/
create or replace trigger df_gnb_cust_aud 
after update or delete
on df_gnb_cust
for each row
begin
  insert into log_df_gnb_cust
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      cust_ix, cust_cd, cust_title, address, area, stax_no,
      cust_type, sp_disc_rt, sp_hnd_rt, hnd_title, ac_ix, stax_ix,
      notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.cust_ix, :old.cust_cd, :old.cust_title, :old.address, :old.area, :old.stax_no,
      :old.cust_type, :old.sp_disc_rt, :old.sp_hnd_rt, :old.hnd_title,
       :old.ac_ix, :old.stax_ix, :old.notes  );
end;
/
--
drop table df_gnb_sp_rt
/
drop table log_df_gnb_sp_rt
/
create table df_gnb_sp_rt
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  sp_rt_ix   number(18,0)  constraint df_gnb_sp_rt_PK primary key,
  sp_rt_type varchar(15)   constraint gnb_sp_rt_type_upper_case
                              check( sp_rt_type = upper( sp_rt_type ) ),
  item_ix    number(18,0)  not null constraint df_gnb_sp_rt_F1
                             references df_item( item_ix ),
  from_dt    date,
  sp_rate    number(10,2),
  mf_disc    number(6,2),
  notes      varchar2(500),
  excise_rate			number(12,2)
)
-- create unique index here ??
create index df_gnb_sp_rt_I1 on min.df_gnb_sp_rt( item_ix )
/
create index df_gnb_sp_rt_I2 on min.df_gnb_sp_rt( from_dt )
/


grant all on df_gnb_sp_rt to min_user
/
create table log_df_gnb_sp_rt
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  sp_rt_ix   number(18,0),
  sp_rt_type varchar(15),
  item_ix    number(18,0),
  from_dt    date,
  sp_rate    number(10,2),
  mf_disc    number(6,2),
  notes      varchar2(500)
)
/
create or replace trigger df_gnb_sp_rt_aud 
after update or delete
on df_gnb_sp_rtfor each row
begin
  insert into log_df_gnb_sp_rt
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      sp_rt_ix, sp_rt_type, item_ix, from_dt,
       sp_rate, mf_disc, notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.sp_rt_ix, :old.sp_rt_type, :old.item_ix, :old.from_dt,
       :old.sp_rate, :old.mf_disc, :old.notes );
 end;
/
--
--  create df_gnb_rjob before creating this table
--
--
drop table tr_gnb_spchbl_detl 
/
drop table tr_gnb_spch
/
drop table log_tr_gnb_spch
/
create table tr_gnb_spch
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  spch_ix     number(18,0)  constraint tr_gnb_spch_PK primary key,
  co_ix       number(18,0)  not null constraint tr_gnb_spch_F1
                               references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_gnb_spch_F2
                               references df_site( site_ix ),
  ref_no      varchar2(15),
  spch_date   date          not null,
  cust_ix     number(18,0)  not null constraint tr_gnb_spch_F3
			      references df_gnb_cust( cust_ix ),
   ord_ix  	    number(18,0),
  gate_pass_no  varchar2(50),
  gate_pass_dt  date,
  desp_thru     varchar2(50),
  terms         varchar2(50),
  desp_to       varchar2(50),
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  spbl_ix       number(18,0),
  narration     varchar2(2000),
  notes         varchar2(500),
  rjob_ix       number(18,0) constraint tr_gnb_spch_f4
                               references df_gnb_rjob( rjob_ix ),
  godown_ix		 	number(18,0),
  mf_ix 				number(18,0) constraint tr_gnb_spch_F5
                               references df_gnb_mf( mf_ix ),
  chal_prf     	char(1),
  tot_item_value	number(12,2),
  freight_amt		number(12,2),
  excise_perc		number(6,2),
  chal_title		varchar2(50),
  excise_title		varchar2(50),
  iss_dtm		date
)
/
create index tr_gnb_spch_I1 on tr_gnb_spch( cust_ix )
/
grant all on tr_gnb_spch to min_user
/
create table log_tr_gnb_spch
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  spch_ix     number(18,0),
  co_ix       number(18,0), 
  site_ix     number(18,0),
  ref_no      varchar2(15),
  spch_date   date,
  cust_ix     number(18,0), 
  ord_ix      number(18,0),
  gate_pass_no  varchar2(50),
  gate_pass_dt  date,
  desp_thru     varchar2(50),
  terms         varchar2(50),
  desp_to            varchar2(50),
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  spbl_ix       number(18,0),
  narration     varchar2(2000),
  notes         varchar2(500),
  rjob_ix       number(18,0)
)
/
create or replace trigger tr_gnb_spch_aud
 after update or delete
on tr_gnb_spch
for each row
begin
  insert into log_tr_gnb_spch
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
  spch_ix, co_ix, site_ix, ref_no, spch_date, cust_ix, ord_ix,
  gate_pass_no, gate_pass_dt, desp_thru, terms, desp_to, veh_no,
  sp_rt_type, spbl_ix, narration, notes, rjob_ix)
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
  :old.spch_ix, :old.co_ix, :old.site_ix, :old.ref_no, :old.spch_date, :old.cust_ix, :old.ord_ix,
  :old.gate_pass_no, :old.gate_pass_dt, :old.desp_thru, :old.terms, :old.desp_to, :old.veh_no,
  :old.sp_rt_type, :old.spbl_ix, :old.narration, :old.notes, :old.rjob_ix );
 end;
/
--
drop table tr_gnb_spchbl_detl
/
drop table log_tr_gnb_spchbl_detl
/
create table tr_gnb_spchbl_detl
( spch_ix     number(18,0)  not null constraint tr_gnb_spchbl_detl_F1
                            references tr_gnb_spch(spch_ix),
  spbl_detl_ix  number(18,0) constraint tr_gnb_spchbl_PK primary key,
  item_ix       number(18,0)  not null constraint tr_gnb_spchbl_detl_F3
                              references df_item( item_ix ),
  ch_qnty	    number(18,4),
  rej_qnty       number(18,4),
  l_rate        number(12,2),
  disc_rate     number(6,2),
  mf_disc       number(6,2),
  mf_tx         number(6,2),
  mf_ci         number(6,2),
  hnd_rate      number(6,2),
  net_rt        number(12,2),
  amt	          number(12,2),
  itld_ix       number(18,0),
  slno          number(5,0),
  excise_rate	 number(12,2),
  rjob_req_ix		number(18,0),
  canc_qnty		number(18,4),
  req_msg		varchar2(100),
  canc_reason		varchar2(10),
  is_canc		char(1),
  iss_dtm 		date 
)
/
grant all on tr_gnb_spchbl_detl to min_user 
/
create index tr_gnb_spchbl_detl_i1 on tr_gnb_spchbl_detl( spch_ix )
/
alter table tr_gnb_spchbl_detl add
	constraint tr_gnb_spchbl_detl_f11
	foreign key ( rjob_req_ix ) 
	references tr_gnb_rjob_req( rjob_req_ix )
/
create index tr_gnb_spchbl_detl_i2 on min.tr_gnb_spchbl_detl( rjob_req_ix )
/ 


--
drop table tr_gnb_spbl
/
drop table log_tr_gnb_spbl
/
create table tr_gnb_spbl
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  spbl_ix     number(18,0)  constraint tr_gnb_spbl_PK primary key,
  co_ix       number(18,0)  not null constraint tr_gnb_spbl_F1
                               references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_gnb_spbl_F2
                               references df_site( site_ix ),
  spbl_no      varchar2(15),
  spbl_date   date,
  cust_ix     number(18,0)  not null constraint tr_gnb_spbl_F3
			      references df_gnb_cust( cust_ix ),
   ord_ix      number(18,0),
  ord_no      varchar2(50),
  ord_dt      date,
  spch_ix     number(18,0)  constraint tr_gnb_spbl_F6
                              references tr_gnb_spch(spch_ix),
  challan_no      varchar2(50),
  challan_dt      date,
  desp_thru       varchar2(50),
  rr_no           varchar2(50),
  rr_dt           date,
  job_ix          number(18,0),
  tot_item_value  number(12,2),
  sp_disc_rt	number(6,2),
  sp_disc_amt	number(12,2),
  sp_hnd_rt     number(6,2),
  sp_hnd_amt    number(12,2),
  cash_rt       number(6,2),
  cash_amt      number(12,2),
  stax_ix       number(18,0) constraint tr_gnb_spbl_F4
                                references df_gnb_stax( stax_ix ),
  stax_rt	number(6,2),
  stax_amt	number(12,2),
  surc_rt	number(6,2),
  surc_amt	number(12,2),
  ro_amt	number(3,2),
  tot_spbl_inv  number(12,2),
  fa_ix         number(18,0)      constraint tr_gnb_spbl_F5
                                references tr_fa( fa_ix ) ,
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  narration     varchar2(2000),
  notes         varchar2(500),
  ac_ix_sale    number(18,0)      constraint tr_gnb_spbl_F7
                                  references df_ac( ac_ix ),
  mf_ix 			number(18,0)  		constraint tr_gnb_spbl_F8
                                  references df_gnb_mf( mf_ix ),
  doc_type      char(1),
  hnd_method 		char(1),
  freight_amt		number(12,2),
  excise_amt		number(12,2),
  excise_perc		number(6,2),
  excise_title		varchar2(50)
)
/
grant all on tr_gnb_spbl to min_user
/


create table log_tr_gnb_spbl
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid     number,
  min_udt     date,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  spbl_ix     number(18,0),
  co_ix       number(18,0),
  site_ix     number(18,0),
  spbl_no      varchar2(15),
  spbl_date   date,
  cust_ix     number(18,0),
   ord_ix      number(18,0),
  ord_no      varchar2(50),
  ord_dt      date,
  spch_ix     number(18,0),
  challan_no      varchar2(50),
  challan_dt      date,
  desp_thru       varchar2(50),
  rr_no           varchar2(50),
  rr_dt           date,
  job_ix          number(18,0),
  tot_item_value  number(12,2),
  sp_disc_rt	number(6,2),
  sp_disc_amt	number(12,2),
  sp_hnd_rt     number(6,2),
  sp_hnd_amt    number(12,2),
  cash_rt       number(6,2),
  cash_amt      number(12,2),
  stax_ix       number(18,0),
  stax_rt	number(6,2),
  stax_amt	number(12,2),
  surc_rt	number(6,2),
  surc_amt	number(12,2),
  ro_amt	number(3,2),
  tot_spbl_inv  number(12,2),
  fa_ix         number(18,0),
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  narration     varchar2(2000),
  notes         varchar2(500)
)
/
create or replace trigger tr_gnb_spbl_aud
 after update or delete
on tr_gnb_spbl
for each row
begin
  insert into log_tr_gnb_spbl
  ( min_mseq, min_uid, min_udt, min_mid, min_stat, spbl_ix , co_ix,
    site_ix, spbl_no, spbl_date, cust_ix, ord_ix, ord_no, ord_dt, spch_ix,
    challan_no, challan_dt, desp_thru, rr_no, rr_dt, job_ix,
    tot_item_value, sp_disc_rt, sp_disc_amt, sp_hnd_rt, sp_hnd_amt,
    cash_rt, cash_amt, stax_ix, stax_rt, stax_amt, surc_rt,
    surc_amt, ro_amt, tot_spbl_inv, fa_ix, veh_no, sp_rt_type,
    narration, notes)
  values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, 
    :old.min_stat, :old.spbl_ix , :old.co_ix, :old.site_ix, :old.spbl_no, 
    :old.spbl_date, :old.cust_ix, :old.ord_ix, :old.ord_no, :old.ord_dt, 
    :old.spch_ix, :old.challan_no, :old.challan_dt, :old.desp_thru, 
    :old.rr_no, :old.rr_dt, :old.job_ix, :old.tot_item_value, 
    :old.sp_disc_rt, :old.sp_disc_amt, :old.sp_hnd_rt, :old.sp_hnd_amt,
    :old.cash_rt, :old.cash_amt, :old.stax_ix, :old.stax_rt, 
    :old.stax_amt, :old.surc_rt, :old.surc_amt, :old.ro_amt, 
    :old.tot_spbl_inv, :old.fa_ix, :old.veh_no, :old.sp_rt_type,
    :old.narration, :old.notes );
end;
/
--
drop table tr_gnb_spbl_detl
/
drop table log_tr_gnb_spbl_detl
/
create table tr_gnb_spbl_detl
( spbl_ix     number(18,0)  not null constraint tr_gnb_spbl_detl_F1
                              references tr_gnb_spbl( spbl_ix ),
  spbl_detl_ix  number(18,0) constraint tr_gnb_spbl_detl_PK primary key,
  item_ix       number(18,0)  not null constraint tr_gnb_spbl_detl_F3
                              references df_item( item_ix ),
  ch_qnty	    number(18,4),
  rej_qnty      number(18,4),
  bl_qnty       number(18,4),
  net_rt        number(12,2),
  amt	        number(12,2),
  slno          number(5,0),
  itld_ix		 number(18,0) constraint tr_gnb_spbl_detl_f4 
										references ti_itld(itld_ix),
  excise_rate	 number(12,2) )
/
grant all on tr_gnb_spbl_detl to min_user 
/
create index tr_gnb_spbl_detl_i1 on tr_gnb_spbl_detl( spbl_ix )
/
create table log_tr_gnb_spbl_detl
( min_mseq      number(18,0),
  spbl_ix       number(18,0),
  spbl_detl_ix  number(18,0),
  item_ix       number(18,0),
  ch_qnty	number(18,4),
  rej_qnty      number(18,4),
  bl_qnty       number(18,4),
  net_rt        number(12,2),
  amt	        number(12,2),
  slno          number(5,0),
  itld_ix		 number(18,0)
)
/
create or replace trigger tr_gnb_spbl_detl_aud
 after update or delete
on tr_gnb_spbl_detl
for each row
begin
  insert into log_tr_gnb_spbl_detl
  ( min_mseq, spbl_ix, spbl_detl_ix, item_ix,
    ch_qnty, rej_qnty, bl_qnty, net_rt, amt, slno )
  values
  ( seq_site.nextval, :old.spbl_ix, :old.spbl_detl_ix, :old.item_ix,
    :old.ch_qnty, :old.rej_qnty, :old.bl_qnty, :old.net_rt, :old.amt, :old.slno ); 
end;
/
---

drop table tr_gnb_ord
/
create table tr_gnb_ord
( min_uid	number	default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  ord_ix	number(18,0) constraint tr_gnb_ord_PK primary key,
  co_ix	number(18,0) not null constraint tr_gnb_ord_F1 
				references df_co( co_ix ),  
  ord_no  	varchar2(50),
  ord_dt	   date,
  cust_ix 	number(18,0) not null constraint tr_gnb_ord_F2
				references df_gnb_cust( cust_ix ),
  their_ord_no	varchar2(50),
  their_ord_dt date,
  transporter	varchar2(250),
  doc_thru		varchar2(250),
  valid_upto_dt date,
  mf_ix     	number(18,0) not null constraint tr_gnb_ord_F3
				references df_gnb_mf( mf_ix )
)  	
/
grant all on tr_gnb_ord to min_user
/

drop table tr_gnb_ord_detl
/
create table tr_gnb_ord_detl
( ord_ix		number(18,0) constraint tr_gnb_ord_detl_F1
				references tr_gnb_ord( ord_ix ),
  ord_detl_ix	number(18,0) constraint tr_gnb_ord_detl_PK primary key,
  slno		number(18,0), 
  item_ix		number(18,0) not null constraint tr_gnb_ord_detl_F2
				references df_item( item_ix ),
  qnty		number(18,4),
  notes		varchar2(200)
)
/
grant all on tr_gnb_ord_detl to min_user
/

//drop table df_gnb_target
// /
create table df_gnb_target
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  target_ix    number(18,0)  constraint df_gnb_target_PK primary key,
  co_ix        number(18,0)  not null constraint tr_gnb_target_F1
                             references df_co( co_ix ),
  ac_ix        number(18,0)  not null constraint tr_gnb_target_F2
                             references df_ac( ac_ix ),
  
  mf_ix        number(18,0)  not null constraint tr_gnb_target_F3
                             references df_gnb_mf( mf_ix ),
  from_dt    date,
  to_dt    date,
  target_amt number(9,2)
)
/
create unique index df_gnb_target_i1 on df_gnb_target(ac_ix, mf_ix, from_dt, to_dt)
/
grant all on df_gnb_target to min_user
/

drop table r$_co_month
/
create table r$_co_month
(
	session_id	number(18,0),
	co_ix			number(18,0),
	month_id		char(6),
	amt			number(14,2)
)
/
grant all on r$_co_month to min_user
/

drop table min.r$_cowise_spbl_gp
/
create table min.r$_cowise_spbl_gp
(	session_id				number(12,0),
	co_ix						number(12,0),
	mf_ix						number(12,0),
	yr_col					number(2,0),
	rpt_month				char(6),
	row_title				varchar(50),
	row_type					number(2,0),
	row_subtype				number(2,0),
	amt						number(14,2)
)
/
grant all on min.r$_cowise_spbl_gp to min_user
/


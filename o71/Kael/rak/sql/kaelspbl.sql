--
drop table df_pt_stax
/
create table df_pt_stax
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  stax_ix    number(18,0)  constraint df_pt_stax_PK primary key,
  stax_cd    char(15)      constraint stax_cd_upper_case 
                             check( stax_cd = upper( stax_cd ) ),
  stax_title varchar2(50)  not null,
  stax_rt    number(4,2),
  surc_rt    number(4,2),
  form_no    varchar2(50),
  stax_type  varchar2(10), /* Unused at present */
  stax_diff  number(4,2),  /* for security deposit */
  stax_state char(2),      /* State of India */
  stax_categ number(2,0),  /* Column no in Stax Registers */
  notes      varchar2(500)
)
/
grant all on df_pt_stax to min_user
/
drop table df_pt_cust
/
create table df_pt_cust
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  cust_ix    number(18,0)  constraint df_pt_cust_PK primary key,
  cust_cd    char(15)      constraint cust_cd_upper_case 
                               check( cust_cd = upper( cust_cd ) ),
  cust_title varchar2(50)  not null,
  address    varchar2(200),
  area       varchar2(15)  constraint area_upper_case 
                               check( area = upper( area ) ) ,
  stax_no    varchar2(200),
  cust_type  varchar2(10),
  sp_disc_rt number(6,2),
  sp_pkg_rt  number(6,2),  
  ac_ix      number(18,0)  not null constraint df_pt_cust_F1 
                                references df_ac( ac_ix ),
  stax_ix    number(18,0)  constraint df_pt_cust_F2 
                                references df_pt_stax( stax_ix ),
  notes      varchar2(500)
)
/
grant all on df_pt_cust to min_user
/
drop table df_pt_sp_rt
/
create table df_pt_sp_rt
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  sp_rt_ix   number(18,0)  constraint df_pt_sp_rt_PK primary key,
  sp_rt_type varchar2(15)   constraint sp_rt_type_upper_case 
                             check( sp_rt_type = upper( sp_rt_type ) ),
  item_ix    number(18,0)  not null constraint df_pt_sp_rt_F1
                             references df_item( item_ix ),
  from_dt    date,
  sp_rate    number(10,2),
  notes      varchar2(500)
)
-- create unique index here ??
create index df_pt_sp_rt_i1 on df_pt_sp_rt(item_ix,sp_rate,from_dt)
/
grant all on df_pt_sp_rt to min_user
/
--
drop table tr_pt_spbl_detl 
/
drop table tr_pt_spbl
/
drop table log_tr_pt_spbl
/
create table tr_pt_spbl
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  spbl_ix     number(18,0)  constraint tr_pt_spbl_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_spbl_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_spbl_F2 
                              references df_site( site_ix ),
  ref_no      varchar2(15),
  spbl_date   date          not null,
  cust_ix     number(18,0)  not null constraint tr_pt_spbl_F3
			      references df_pt_cust( cust_ix ), 
  cust_ordno  varchar2(15),
  cust_orddt  date,
  godown_ix   number(18,0)   constraint tr_pt_spbl_f6
					references df_godown(godown_ix),
  desp_thru   varchar2(50),
  lr_no       varchar2(50),
  lr_dt       date,
  fr_topay_paid varchar2(10),
  fr_amt      number(10,2),
  tot_item_value number(12,2),
  sp_disc_rt	numeric(6,2),
  sp_disc_amt	numeric(12,2),
  sp_pkg_rt	numeric(6,2),
  sp_pkg_amt	numeric(12,2),
  stax_ix       numeric(18,0) constraint tr_pt_spbl_F4
                                references df_pt_stax( stax_ix ),
  stax_rt	numeric(6,2),
  stax_amt	numeric(12,2),
  surc_rt	numeric(6,2),
  surc_amt	numeric(12,2),
  ro_amt	numeric(3,2),
  tot_spbl_inv  numeric(12,2),
  stax_diff_rt	numeric(6,2),
  stax_diff_amt	numeric(12,2),
  fa_ix         number(18,0)      constraint tr_pt_spbl_F5
                                references tr_fa( fa_ix ) ,
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  narration     varchar2(2000),
  notes         varchar2(500),
  tiller_ix     number(18,0) constraint tr_ptspbl_f7
					references tr_pt_prod(tiller_ix),
  issue_type    varchar2(15)	
)
/
grant all on tr_pt_spbl to min_user
/
create table log_tr_pt_spbl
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
  ref_no      varchar2(15),
  spbl_date   date,
  cust_ix     number(18,0), 
  cust_ordno  varchar2(15),
  cust_orddt  date,
  desp_thru   varchar2(50),
  lr_no       varchar2(50),
  lr_dt       date,
  fr_topay_paid varchar2(10),
  fr_amt      number(10,2),
  tot_item_value number(12,2),
  sp_disc_rt	numeric(6,2),
  sp_disc_amt	numeric(12,2),
  sp_pkg_rt	numeric(6,2),
  sp_pkg_amt	numeric(12,2),
  stax_ix       numeric(18,0),
  stax_rt	numeric(6,2),
  stax_amt	numeric(12,2),
  surc_rt	numeric(6,2),
  surc_amt	numeric(12,2),
  ro_amt	numeric(3,2),
  tot_spbl_inv  numeric(12,2),
  stax_diff_rt	numeric(6,2),
  stax_diff_amt	numeric(12,2),
  fa_ix         number(18,0),
  veh_no        varchar2(20),
  sp_rt_type    varchar2(20),
  narration     varchar2(2000),
  notes         varchar2(500)
)
/
create or replace trigger tr_pt_spbl_aud
after update or delete
on tr_pt_spbl
for each row
begin
  insert into log_tr_pt_spbl
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    spbl_ix, co_ix, site_ix, ref_no, spbl_date,
    cust_ix, cust_ordno, cust_orddt, desp_thru,
    lr_no, lr_dt, fr_topay_paid, fr_amt, tot_item_value,
    sp_disc_rt, sp_disc_amt, sp_pkg_rt, sp_pkg_amt, stax_ix,
    stax_rt, stax_amt, surc_rt, surc_amt, ro_amt,
    tot_spbl_inv, stax_diff_rt, stax_diff_amt,
    fa_ix, veh_no, sp_rt_type, narration, notes )
  values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
    :old.spbl_ix, :old.co_ix, :old.site_ix, :old.ref_no, :old.spbl_date,
    :old.cust_ix, :old.cust_ordno, :old.cust_orddt, :old.desp_thru,
    :old.lr_no, :old.lr_dt, :old.fr_topay_paid, :old.fr_amt, :old.tot_item_value,
    :old.sp_disc_rt, :old.sp_disc_amt, :old.sp_pkg_rt, :old.sp_pkg_amt, :old.stax_ix,
    :old.stax_rt, :old.stax_amt, :old.surc_rt, :old.surc_amt, :old.ro_amt,
    :old.tot_spbl_inv, :old.stax_diff_rt, :old.stax_diff_amt,
    :old.fa_ix, :old.veh_no, :old.sp_rt_type, :old.narration, :old.notes );
end;
/
--
drop table tr_pt_spbl_detl
/
drop table log_tr_pt_spbl_detl
/
create table tr_pt_spbl_detl
( spbl_ix     number(18,0)  not null constraint tr_pt_spbl_detl_F1
                              references tr_pt_spbl( spbl_ix ),
  spbl_detl_ix  number(18,0)  constraint tr_pt_spbl_detl_PK primary key,
  item_ix       number(18,0)  not null constraint tr_pt_spbl_detl_F2
                              references df_item( item_ix ),
  qnty	    number(18,4),
  rate      number(12,2),
  amt	    number(12,2),
  itld_ix   number(18,0)      not null,
  narration varchar2(2000),
  notes     varchar2(500),
  sp_ordind_detl_ix number(18,0) constraint tr_pt_spbl_detl_F3 
                                 references tr_pt_sp_ordind_detl( sp_ordind_detl_ix ),
  slno      number(5,0)
)
/
grant all on tr_pt_spbl_detl to min_user
/
create index tr_pt_spbl_detl_i1 on tr_pt_spbl_detl( spbl_ix )
/
create table log_tr_pt_spbl_detl
( min_mseq   number(18,0),
  spbl_ix    number(18,0),
  spbl_detl_ix  number(18,0),
  item_ix       number(18,0),
  qnty	    number(18,4),
  rate      number(12,2),
  amt	    number(12,2),
  itld_ix   number(18,0),
  narration varchar2(2000),
  notes     varchar2(500),
  sp_ordind_detl_ix number(18,0),
  slno      number(5,0)
)
/
create or replace trigger tr_pt_spbl_detl_aud
after update or delete
on tr_pt_spbl_detl
for each row
begin
  insert into log_tr_pt_spbl_detl
  ( min_mseq, 
    spbl_ix, spbl_detl_ix, item_ix, qnty, rate,
    amt, itld_ix, narration, notes,
    sp_ordind_detl_ix, slno
  )
  values
  ( seq_site.nextval, 
    :old.spbl_ix, :old.spbl_detl_ix, :old.item_ix, :old.qnty, :old.rate,
    :old.amt, :old.itld_ix, :old.narration, :old.notes, 
    :old.sp_ordind_detl_ix, :old.slno
  );
end;
/
drop table tr_pt_sp_ordind_detl
/
drop table tr_pt_sp_ordind
/
drop table log_tr_pt_sp_ordind
/
create table tr_pt_sp_ordind
( min_uid          number        default UID,
  min_udt          date          default sysdate,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  sp_ordind_ix     number(18,0)  constraint tr_pt_sp_ordind_PK primary key,
  co_ix            number(18,0)  not null constraint tr_pt_sp_ordind_F1
                                   references df_co( co_ix ),
  site_ix          number(18,0)  not null constraint tr_pt_sp_ordind_F2
                                   references df_site( site_ix ),
  cust_ix          number(18,0)  not null constraint tr_pt_sp_ordind_F3
                                   references df_pt_cust( cust_ix ),
  ref_no	   varchar2(15),
  sp_ordind_dt	   date          not null,
  narration      varchar2(2000)
)
/
grant all on tr_pt_sp_ordind to min_user  
/
create table log_tr_pt_sp_ordind
( min_muid         number        default UID,
  min_mudt         date          default sysdate,
  min_mseq         number(18,0),
  min_uid          number,
  min_udt          date,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  sp_ordind_ix     number(18,0),
  co_ix            number(18,0),
  site_ix          number(18,0),
  cust_ix          number(18,0),
  ref_no	   varchar2(15),
  sp_ordind_dt	   date,
  narration      varchar2(2000)
)
/
create or replace trigger tr_pt_sp_ordind_aud
after update or delete
on tr_pt_sp_ordind
for each row
begin
  insert into log_tr_pt_sp_ordind
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    notes, sp_ordind_ix, co_ix, site_ix, cust_ix, 
    ref_no, sp_ordind_dt, narration )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid,
    :old.min_stat, :old.notes, :old.sp_ordind_ix, :old.co_ix,
    :old.site_ix, :old.cust_ix, :old.ref_no, :old.sp_ordind_dt, 
    :old.narration );
end;
/
--
drop table tr_pt_sp_ordind_detl
/
drop table log_tr_pt_sp_ordind_detl
/
create table tr_pt_sp_ordind_detl
( sp_ordind_ix   number(18,0)  not null constraint tr_pt_sp_ordind_detl_F1
                                 references tr_pt_sp_ordind( sp_ordind_ix ),
  sp_ordind_detl_ix  number(18,0)  constraint tr_pt_sp_ordind_detl_PK primary key,
  item_ix        number(18,0)  not null constraint tr_pt_sp_ordind_detl_F2
                                 references df_item( item_ix ),
  qnty	         number(18,4),
  req_within     number(4,0),
  notes          varchar2(500),
  narration      varchar2(2000),
  comp_status    varchar2(10),
  slno 	         number(5,0)
)
/
grant all on tr_pt_sp_ordind_detl to min_user
/
create index tr_pt_sp_ordind_detl_i1 on tr_pt_sp_ordind_detl( sp_ordind_ix ) 
/
create table log_tr_pt_sp_ordind_detl
( min_mseq       number(18,0),
  sp_ordind_ix       number(18,0),
  sp_ordind_detl_ix  number(18,0),
  item_ix        number(18,0),
  qnty	         number(18,4),
  req_within     number(4,0),
  notes          varchar2(500),
  narration      varchar2(2000),
  comp_status    varchar2(10),
  slno 	         number(5,0)
)
/
create or replace trigger tr_pt_sp_ordind_detl_aud
after update or delete
on tr_pt_sp_ordind_detl
for each row
begin
  insert into log_tr_pt_sp_ordind_detl
  ( min_mseq, sp_ordind_ix, sp_ordind_detl_ix, item_ix,
    qnty, req_within, notes, narration, comp_status, slno )
  values
  ( seq_site.nextval, :old.sp_ordind_ix, :old.sp_ordind_detl_ix, :old.item_ix,
    :old.qnty, :old.req_within, :old.notes, :old.narration, :old.comp_status, :old.slno );
end;
/
-- funtion to get the rate of an item based on rate type & date
-- usage
--    f_sp_rt( item_ix, date_of_rate, rate_type )
--    return rate, <null> if no rate found
--
-- -- -- probably granting execute rights to public is reqd [...in 7.1]
create or replace 
function f_sp_rt ( p_item_ix    in number, 
                   p_rate_dt    in date, 
                   p_sp_rt_type in varchar2 )
  return number
is
  v_sp_rate "MIN"."DF_PT_SP_RT"."SP_RATE"%type ;
begin
  select tp.sp_rate into v_sp_rate
    from "MIN"."DF_PT_SP_RT" tp
   where tp.item_ix = p_item_ix and
         upper( tp.sp_rt_type ) = upper( p_sp_rt_type ) and
         tp.from_dt = ( select max( ts.from_dt )
                          from "MIN"."DF_PT_SP_RT" ts
                         where ts.item_ix = p_item_ix and
                               upper( ts.sp_rt_type ) = upper( p_sp_rt_type ) and
                               ts.from_dt <= p_rate_dt ) ;
  return( v_sp_rate ) ;

exception
  when others then
    return( null ) ;
end ;          
/
grant execute on f_sp_rt to min_user
/



--
-- Workshop Job Billing 
--
drop table df_gnb_rjob
/
drop table log_df_gnb_rjob
/
create table df_gnb_rjob
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  rjob_ix    number(18,0)  constraint df_gnb_rjob primary key,
  rjob_no    varchar2(50),
  doc_dt     date,
  cust_ix    number(18,0)  not null constraint tr_gnb_rjob_f1
			      references df_gnb_cust( cust_ix ),
  co_ix      number(18,0)  not null constraint tr_gnb_rjob_f2
                               references df_co( co_ix ),
  site_ix    number(18,0)  not null constraint tr_gnb_rjob_f3
                               references df_site( site_ix ),
  cust_title varchar2(50),
  address    varchar2(200),
  reg_no     varchar2(50),
  reg_dt     date,
  eng_no     varchar2(50),
  eng_model  varchar2(50),
  chas_no    varchar2(50),
  chas_model varchar2(50),
  kms        number(10,0),
  rjob_desc  varchar2(2000),
  cust_ordno varchar2(50),
  cust_orddt date,
  rjob_type  varchar2(15),
  warr_ordno varchar2(50),
  cmpl_dt    date,
  sale_dt    date,
  unit_slno  varchar2(50),      
  notes      varchar2(500)
)
/
grant all on df_gnb_rjob to min_user
/
create table log_df_gnb_rjob
( min_mseq   number(18,0),
  min_uid    number(18,0),
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  rjob_ix    number(18,0),
  rjob_no    varchar2(50),
  doc_dt     date,
  cust_ix    number(18,0),
  co_ix      number(18,0),
  site_ix    number(18,0),
  cust_title varchar2(50),
  address    varchar2(200),
  reg_no     varchar2(50),
  reg_dt     date,
  eng_no     varchar2(50),
  eng_model  varchar2(50),
  chas_no    varchar2(50),
  chas_model varchar2(50),
  kms        number(10,0),
  rjob_desc  varchar2(2000),
  cust_ordno varchar2(50),
  cust_orddt date,
  rjob_type  varchar2(15),
  warr_ordno varchar2(50),
  cmpl_dt    date,
  sale_dt    date,
  unit_slno  varchar2(50),      
  notes      varchar2(500)
)
/
create or replace trigger df_gnb_rjob_aud 
after update or delete
on 
df_gnb_rjob
for each row
begin
  insert into log_df_gnb_rjob
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      rjob_ix, rjob_no, doc_dt, cust_ix, co_ix, site_ix,
      cust_title, address, reg_no, reg_dt, eng_no, eng_model,
      chas_no, chas_model, kms, rjob_desc, cust_ordno, 
      cust_orddt, rjob_type, warr_ordno, cmpl_dt, sale_dt,
      unit_slno, notes )  
values    
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.rjob_ix, :old.rjob_no, :old.doc_dt, :old.cust_ix, 
      :old.co_ix, :old.site_ix, :old.cust_title, :old.address, 
      :old.reg_no, :old.reg_dt, :old.eng_no, :old.eng_model,
      :old.chas_no, :old.chas_model, :old.kms, :old.rjob_desc, 
      :old.cust_ordno, :old.cust_orddt, :old.rjob_type, 
      :old.warr_ordno, :old.cmpl_dt, :old.sale_dt, 
      :old.unit_slno, :old.notes );  
end;
/
--
alter table tr_gnb_spch
add ( rjob_ix number(18,0) constraint tr_gnb_spch_f4
                           references df_gnb_rjob( rjob_ix ) )
/
alter table log_tr_gnb_spch
add ( rjob_ix number(18,0) )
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

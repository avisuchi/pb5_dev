
--
--  Supplier Master
--
drop table df_pt_supp
/
drop table log_df_pt_supp
/
create table df_pt_supp
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  supp_ix    number(18,0)  constraint df_pt_supp_PK primary key,
  supp_cd    char(15)      constraint supp_cd_upper_case 
                               check( supp_cd = upper( supp_cd ) ),
  supp_title varchar2(50)  not null,
  address    varchar2(200),
  area       varchar2(15)  constraint supp_area_upper_case 
                               check( area = upper( area ) ) ,
  stax_no    varchar2(200),
  supp_type  varchar2(10),
  ac_ix      number(18,0)  not null constraint df_pt_supp_F1 
                                references df_ac( ac_ix ),
  stax_ix    number(18,0)  constraint df_pt_supp_F2 
                                references df_pt_stax( stax_ix ),
  category   varchar2(15)
)
/
grant all on df_pt_supp to min_user
/
--
create table log_df_pt_supp
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,        
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  supp_ix    number(18,0),
  supp_cd    char(15),
  supp_title varchar2(50),
  address    varchar2(200),
  area       varchar2(15),
  stax_no    varchar2(200),
  supp_type  varchar2(10),
  ac_ix      number(18,0),
  stax_ix    number(18,0),
  category   varchar2(15)
)
/
create or replace trigger df_pt_supp_aud
after update or delete
on df_pt_supp
for each row
begin
  insert into log_df_pt_supp
    ( min_mseq, min_uid, min_udt, min_mid, min_stat, 
      notes, supp_ix, supp_cd, supp_title, address, area,
      stax_no, supp_type, ac_ix, stax_ix, category )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, 
      :old.min_stat, :old.notes, :old.supp_ix, :old.supp_cd, 
      :old.supp_title, :old.address, :old.area, :old.stax_no, 
      :old.supp_type, :old.ac_ix, :old.stax_ix, :old.category   );
end;
/
--
--   Indent
--
drop table tr_pt_spind_detl
/
drop table tr_pt_spind
/
drop table log_tr_pt_spind
/
create table tr_pt_spind
( min_uid          number        default UID,
  min_udt          date          default sysdate,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  spind_ix         number(18,0)  constraint tr_pt_spind_PK primary key,
  co_ix            number(18,0)  not null constraint tr_pt_spind_F1
                                   references df_co( co_ix ),
  site_ix          number(18,0)  not null constraint tr_pt_spind_F2
                                   references df_site( site_ix ),
  ref_no	   varchar2(15),
  spind_dt	   date          not null,
  person           varchar2(15),
  dept             varchar2(15),
  narration      varchar2(2000)
)
/
grant all on tr_pt_spind to min_user  
/
create table log_tr_pt_spind
( min_muid         number        default UID,
  min_mudt         date          default sysdate,
  min_mseq         number(18,0),
  min_uid          number,
  min_udt          date,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  spind_ix         number(18,0),
  co_ix            number(18,0),
  site_ix          number(18,0),
  ref_no	   varchar2(15),
  spind_dt	   date,
  person           varchar2(15),
  dept             varchar2(15),
  narration      varchar2(2000)
)
/
create or replace trigger tr_pt_spind_aud
after update or delete
on tr_pt_spind
for each row
begin
  insert into log_tr_pt_spind
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    notes, spind_ix, co_ix, site_ix, ref_no, spind_dt,
    person, dept, narration )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid,
    :old.min_stat, :old.notes, :old.spind_ix, :old.co_ix,
    :old.site_ix, :old.ref_no, :old.spind_dt, :old.person,
    :old.dept, :old.narration );
end;
/
--
drop table tr_pt_spind_detl
/
drop table log_tr_pt_spind_detl
/
create table tr_pt_spind_detl
( spind_ix       number(18,0)  not null constraint tr_pt_spind_detl_F1
                                 references tr_pt_spind( spind_ix ),
  spind_detl_ix  number(18,0)  constraint tr_pt_spind_detl_pk primary key,
  item_ix        number(18,0)  not null constraint tr_pt_spind_detl_F2
                                 references df_item( item_ix ),
  qnty	         number(18,4),
  req_dt         date,
  notes          varchar2(500),
  narration      varchar2(2000),
  comp_status    varchar2(10),
  slno		number(5,0)
)
/
grant all on tr_pt_spind_detl to min_user
/
create index tr_pt_spind_detl_i1 on tr_pt_spind_detl( spind_ix )
/
create table log_tr_pt_spind_detl
( min_mseq       number(18,0),
  spind_ix       number(18,0),
  spind_detl_ix  number(18,0),
  item_ix        number(18,0),
  qnty	         number(18,4),
  req_dt         date,
  notes          varchar2(500),
  narration      varchar2(2000),
  comp_status    varchar2(10),
  slno           number(5,0)
)
/
create or replace trigger tr_pt_spind_detl_aud
after update or delete
on tr_pt_spind_detl
for each row
begin
  insert into log_tr_pt_spind_detl
  ( min_mseq, spind_ix, spind_detl_ix, item_ix,
    qnty, req_dt, notes, narration, comp_status, slno )
  values
  ( seq_site.nextval, :old.spind_ix, :old.spind_detl_ix, :old.item_ix,
    :old.qnty, :old.req_dt, :old.notes, :old.narration, :old.comp_status,
    :old.slno );
end;
/
--
--    quotation
--
drop table tr_pt_spquot_detl
/
drop table tr_pt_spquot
/
drop table log_tr_pt_spquot
/
create table tr_pt_spquot
( min_uid          number        default UID,
  min_udt          date          default sysdate,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  spquot_ix        number(18,0)  constraint tr_pt_spquot_PK primary key,
  ref_no	   varchar2(15),
  doc_dt	   date          not null,
  supp_ix          number(18,0)  constraint tr_pt_spquot_F1
                                   references df_pt_supp( supp_ix ),
  supp_ref_no      varchar2(15),
  supp_doc_dt      date,
  narration      varchar2(2000)
)
/
grant all on tr_pt_spquot to min_user  
/
create table log_tr_pt_spquot
( min_muid         number        default UID,
  min_mudt         date          default sysdate,
  min_mseq         number(18,0),
  min_uid          number,
  min_udt          date,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  spquot_ix        number(18,0),
  ref_no	   varchar2(15),
  doc_dt           date,
  supp_ix          number(18,0),
  supp_ref_no      varchar2(15),
  supp_doc_dt      date,
  narration      varchar2(2000)
)
/
create or replace trigger tr_pt_spquot_aud
after update or delete
on tr_pt_spquot
for each row
begin
  insert into log_tr_pt_spquot
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    notes, spquot_ix, ref_no, doc_dt, supp_ix,
    supp_ref_no, supp_doc_dt, narration
  )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
    :old.notes, :old.spquot_ix, :old.ref_no, :old.doc_dt, :old.supp_ix,
    :old.supp_ref_no, :old.supp_doc_dt, :old.narration
  );
end;
/
--
drop table tr_pt_spquot_detl
/
drop table log_tr_pt_spquot_detl
/
create table tr_pt_spquot_detl
( spquot_ix      number(18,0)  not null constraint tr_pt_spquot_detl_F1
                                 references tr_pt_spquot( spquot_ix ),
  spquot_detl_ix number(18,0)  constraint tr_pt_spquot_detl_PK primary key,
  item_ix        number(18,0)  not null constraint tr_pt_spquot_detl_F2
                                 references df_item( item_ix ),
  qnty	         number(18,4),
  rate           number(12,2),
  dely           varchar2(50),
  pmt_terms      varchar2(50),
  validity       varchar2(50),
  notes          varchar2(500),
  narration      varchar2(2000),
  spind_detl_ix  number(18,0)  constraint tr_pt_spquot_detl_F3 
                                 references tr_pt_spind_detl( spind_detl_ix ),  
  speng_detl_ix  number(18,0),     /* to enquiries sent */
  slno           number(5,0)
)
/
grant all on tr_pt_spquot_detl to min_user
/
create index tr_pt_spquot_detl_i1 on tr_pt_spquot_detl( spquot_ix )
/
create table log_tr_pt_spquot_detl
( min_mseq       number(18,0),
  spquot_ix      number(18,0),
  spquot_detl_ix number(18,0),
  item_ix        number(18,0),
  qnty	         number(18,4),
  rate           number(12,2),
  dely           varchar2(50),
  pmt_terms      varchar2(50),
  validity       varchar2(50),
  notes          varchar2(500),
  narration      varchar2(2000),
  spind_detl_ix  number(18,0),
  speng_detl_ix  number(18,0),
  slno           number(5,0)
)
/
create or replace trigger tr_pt_spquot_detl_aud
after update or delete
on tr_pt_spquot_detl
for each row
begin
  insert into log_tr_pt_spquot_detl
  ( min_mseq, spquot_ix, spquot_detl_ix, item_ix,
    qnty, rate, dely, pmt_terms, validity,
    notes, narration, spind_detl_ix, speng_detl_ix, slno
  )
  values
  ( seq_site.nextval, :old.spquot_ix, :old.spquot_detl_ix, :old.item_ix,
    :old.qnty, :old.rate, :old.dely, :old.pmt_terms, :old.validity,
    :old.notes, :old.narration, :old.spind_detl_ix, :old.speng_detl_ix, :old.slno
  );
end;
/
--
--    Purchase Order
--
drop table tr_pt_sppurc_detl
/
drop table tr_pt_sppurc
/
drop table log_tr_pt_sppurc
/
create table tr_pt_sppurc
( min_uid          number        default UID,
  min_udt          date          default sysdate,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  co_ix            number(18,0)  constraint tr_pt_sppurc_F1
                                   references df_co( co_ix ),
  site_ix          number(18,0)  constraint tr_pt_sppurc_F2
                                   references df_site( site_ix ),
  sppurc_ix        number(18,0)  constraint tr_pt_sppurc_PK primary key,
  ref_no	   varchar2(15),
  doc_dt	   date          not null,
  supp_ix          number(18,0)  constraint tr_pt_sppurc_F3
                                   references df_pt_supp( supp_ix ),
  supp_ref_no      varchar2(15),
  supp_doc_dt      date,
  pmt_terms	   varchar2(200),
  stax_ix          number(18,0) constraint tr_pt_sppurc_F4
                                  references df_pt_stax( stax_ix ),
  narration      varchar2(2000)
)
/
grant all on tr_pt_sppurc to min_user  
/
create table log_tr_pt_sppurc
( min_muid         number        default UID,
  min_mudt         date          default sysdate,
  min_mseq         number(18,0),
  min_uid          number,
  min_udt          date,
  min_mid          varchar2(50),
  min_stat         varchar2(50),
  notes            varchar2(500),
  co_ix            number(18,0),
  site_ix          number(18,0),
  sppurc_ix        number(18,0),
  ref_no	   varchar2(15),
  doc_dt	   date,
  supp_ix          number(18,0),
  supp_ref_no      varchar2(15),
  supp_doc_dt      date,
  pmt_terms	   varchar2(200),
  stax_ix          number(18,0),
  narration        varchar2(2000)
)
/
create or replace trigger tr_pt_sppurc_aud
after update or delete
on tr_pt_sppurc
for each row
begin
  insert into log_tr_pt_sppurc
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    notes, co_ix, site_ix, sppurc_ix, ref_no,
    doc_dt, supp_ix, supp_ref_no, supp_doc_dt,
    pmt_terms, stax_ix, narration
  )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid,
    :old.min_stat, :old.notes, :old.co_ix, :old.site_ix,
    :old.sppurc_ix, :old.ref_no, :old.doc_dt, :old.supp_ix,
    :old.supp_ref_no, :old.supp_doc_dt, :old.pmt_terms,
    :old.stax_ix, :old.narration
  );
end;
/
--
create table tr_pt_sppurc_detl
( sppurc_ix      number(18,0)  not null constraint tr_pt_sppurc_detl_F1
                                 references tr_pt_sppurc( sppurc_ix ),
  sppurc_detl_ix number(18,0)  constraint tr_pt_sppurc_detl_pk primary key,
  item_ix        number(18,0)  not null constraint tr_pt_sppurc_detl_F2
                                 references df_item( item_ix ),
  qnty	         number(18,4),
  rate           number(12,2),
  dely           date,
  notes          varchar2(500),
  narration      varchar2(2000),
  spind_detl_ix  number(18,0) constraint tr_pt_sppurc_detl_F3
                                references tr_pt_spind_detl( spind_detl_ix ),
  spquot_detl_ix number(18,0) constraint tr_pt_sppurc_detl_F4
                                references tr_pt_spquot_detl( spquot_detl_ix ),
  slno           number(5,0)
)
/
grant all on tr_pt_sppurc_detl to min_user
/
create index tr_pt_sppurc_detl_i1 on tr_pt_sppurc_detl( sppurc_ix )
/
create table log_tr_pt_sppurc_detl
( min_mseq       number(18,0),
  sppurc_ix      number(18,0),
  sppurc_detl_ix number(18,0),
  item_ix        number(18,0),
  qnty	         number(18,4),
  rate           number(12,2),
  dely           date,
  notes          varchar2(500),
  narration      varchar2(2000),
  spind_detl_ix  number(18,0),
  spquot_detl_ix number(18,0),
  slno           number(5,0)
)
/
create or replace trigger tr_pt_spurc_detl_aud
after update or delete
on tr_pt_sppurc_detl
for each row
begin
  insert into log_tr_pt_sppurc_detl
  ( min_mseq, sppurc_ix, sppurc_detl_ix,
    item_ix, qnty, rate, dely, notes,
    narration, spind_detl_ix,
    spquot_detl_ix, slno 
  )
  values
  ( seq_site.nextval, :old.sppurc_ix, :old.sppurc_detl_ix,
    :old.item_ix, :old.qnty, :old.rate, :old.dely, :old.notes,
    :old.narration, :old.spind_detl_ix,
    :old.spquot_detl_ix, :old.slno 
  );
end;
/
--
-- AMENDMEND OF PURCH ORDER
--
drop table tr_pt_sppurc_amdmnd_detl
/
create table tr_pt_sppurc_amdmnd_detl
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  amdmnd_ix      number(18,0)  constraint tr_pt_sppurc_amndmnd_detl_pk
														 primary key,
  amdmnd_no      varchar2(15),
  sppurc_ix      number(18,0)  not null constraint tr_pt_sppurc_amndmnd_detl_F1
                          references tr_pt_sppurc( sppurc_ix ),
  sppurc_detl_ix number(18,0)  constraint tr_pt_sppurc_amndmnd_detl_F2 
								references tr_pt_sppurc_detl( sppurc_detl_ix ),
  item_ix        number(18,0)  not null constraint tr_pt_sppurc_amndmnd_detl_F3
                        references df_item( item_ix ),
  amdmnd_dt			date,
  qnty	         number(18,4),
  rate           number(12,2),
  po_qnty		number(18,4),
  po_rate           number(12,2),
  dely           date,
  notes          varchar2(500),
  narration      varchar2(2000),
  spind_detl_ix  number(18,0) constraint tr_pt_sppurc_amdmnd_detl_F4
                          references tr_pt_spind_detl( spind_detl_ix ),
  spquot_detl_ix number(18,0) constraint tr_pt_sppurc_amdmnd_detl_F5
                          references tr_pt_spquot_detl( spquot_detl_ix ),
  slno           number(5,0)
)
/
grant all on tr_pt_sppurc_amdmnd_detl to min_user
/
--
--    MRIN ( Goods Receipt )
--
drop table tr_pt_spmrin_detl
/
drop table tr_pt_spmrin
/
drop table log_tr_pt_spmrin
/
create table tr_pt_spmrin
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  notes          varchar2(500),
  co_ix          number(18,0)  constraint tr_pt_spmrin_F1
                                 references df_co( co_ix ),
  site_ix        number(18,0)  constraint tr_pt_spmrin_F2
                                 references df_site( site_ix ),
  spmrin_ix      number(18,0)  constraint tr_pt_spmrin_PK primary key,
  ref_no	 varchar2(15),
  doc_dt	 date          not null,
  supp_ix        number(18,0)  constraint tr_pt_spmrin_F3
                                 references df_pt_supp( supp_ix ),
  matl_val       number(14,2),  /* totals from detail */
  adj_amt        number(14,2),  /* totals from detail */
  supp_tot_amt   number(14,2),  /* totals from detail */
  ptax_amt       number(14,2),  /* totals from detail */
  narration      varchar2(2000),
  lc_ix			  number(18,0) 	constraint tr_pt_spmrin_F5
                                 references tr_pt_lc( lc_ix )		
)
/
grant all on tr_pt_spmrin to min_user  
/
create table log_tr_pt_spmrin
( min_muid       number        default UID,
  min_mudt       date          default sysdate,
  min_mseq       number(18,0),
  min_uid        number,
  min_udt        date,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  notes          varchar2(500),
  co_ix          number(18,0),
  site_ix        number(18,0),
  spmrin_ix      number(18,0),
  ref_no	 varchar2(15),
  doc_dt	 date,
  supp_ix        number(18,0),
  matl_val       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  narration      varchar2(2000)
)
/
create or replace trigger tr_pt_spmrin_aud
after update or delete
on tr_pt_spmrin
for each row
begin
  insert into log_tr_pt_spmrin
  ( min_mseq, min_uid, min_udt, min_mid,
    min_stat, notes, co_ix, site_ix, spmrin_ix,
    ref_no, doc_dt, supp_ix, matl_val, adj_amt, 
    supp_tot_amt, ptax_amt, narration
  )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid,
    :old.min_stat, :old.notes, :old.co_ix, :old.site_ix,
    :old.spmrin_ix, :old.ref_no, :old.doc_dt, :old.supp_ix,
    :old.matl_val, :old.adj_amt, :old.supp_tot_amt, :old.ptax_amt, 
    :old.narration
  );
end;
/
--
create table tr_pt_spmrin_detl
( spmrin_ix      number(18,0)  not null constraint tr_pt_spmrin_detl_F1
                                 references tr_pt_spmrin( spmrin_ix ),
  spmrin_detl_ix number(18,0)  constraint tr_pt_spmrin_detl_pk primary key,
  item_ix        number(18,0)  not null constraint tr_pt_spmrin_detl_F2
                                 references df_item( item_ix ),
  qnty_recd      number(18,4),
  qnty_accepted  number(18,4),
  itld_ix	 number(18,0),
  rate           number(12,2),
  matl_val       number(14,2),
  stax_ix        number(18,0) constraint tr_pt_spmrin_detl_f4
                                references df_pt_stax( stax_ix ),
  stax_amt       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  insp_remarks   varchar2(200),
  notes          varchar2(500),
  narration      varchar2(2000),
  supp_doc_ref	 varchar2(15),
  supp_doc_dt    date,
  sppurc_detl_ix  number(18,0) constraint tr_pt_spmrin_detl_F3
                                 references tr_pt_sppurc_detl( sppurc_detl_ix ),
  slno		  number(5,0)
)
/
grant all on tr_pt_spmrin_detl to min_user
/
create index tr_pt_spmrin_detl_i1 on tr_pt_spmrin_detl( spmrin_ix )
/
create table log_tr_pt_spmrin_detl
( min_mseq       number(18,0),
  spmrin_ix      number(18,0),
  spmrin_detl_ix number(18,0),
  item_ix        number(18,0),
  qnty_recd      number(18,4),
  qnty_accepted  number(18,4),
  itld_ix	 number(18,0),
  rate           number(12,2),
  matl_val       number(14,2),
  stax_ix        number(18,0),
  stax_amt       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  insp_remarks   varchar2(200),
  notes          varchar2(500),
  narration      varchar2(2000),
  supp_doc_ref	 varchar2(15),
  supp_doc_dt    date,
  sppurc_detl_ix  number(18,0),
  slno           number(5,0)
)
/
create or replace trigger tr_pt_spmrin_detl_aud
after update or delete
on tr_pt_spmrin_detl
for each row
begin
  insert into log_tr_pt_spmrin_detl
  ( min_mseq, spmrin_ix, spmrin_detl_ix, item_ix,
    qnty_recd, qnty_accepted, rate, itld_ix, matl_val,
    stax_ix, adj_amt, supp_tot_amt, ptax_amt, insp_remarks,
    notes, narration, supp_doc_ref, supp_doc_dt,
    sppurc_detl_ix, slno
  )
  values
  ( seq_site.nextval, :old.spmrin_ix, :old.spmrin_detl_ix, :old.item_ix,
    :old.qnty_recd, :old.qnty_accepted, :old.rate, :old.itld_ix, :old.matl_val,
    :old.stax_ix, :old.adj_amt, :old.supp_tot_amt, :old.ptax_amt, :old.insp_remarks,
    :old.notes, :old.narration, :old.supp_doc_ref, :old.supp_doc_dt,
    :old.sppurc_detl_ix, :old.slno );
end;
/
--
--    BLPS ( Bills Passed Register )
--
drop table tr_pt_spblps_detl
/
drop table tr_pt_spblps
/
drop table log_tr_pt_spblps
/
drop table log_tr_pt_spblps_detl
/
create table tr_pt_spblps
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  notes          varchar2(500),
  co_ix          number(18,0)  constraint tr_pt_spblps_F1
                                 references df_co( co_ix ),
  site_ix        number(18,0)  constraint tr_pt_spblps_F2
                                 references df_site( site_ix ),
  spblps_ix      number(18,0)  constraint tr_pt_spblps_PK primary key,
  ref_no	 varchar2(15),
  doc_dt	 date          not null,
  supp_ix        number(18,0)  constraint tr_pt_spblps_F3
                                 references df_pt_supp( supp_ix ),
  pb_ix          number(18,0)  constraint tr_pt_spblps_F4
                                 references df_pb( pb_ix ),
  ac_ix_purc     number(18,0)  constraint tr_pt_spblps_F6
                                references df_ac( ac_ix ),
  fa_ix          number(18,0)  constraint tr_pt_spblps_f7
                                references tr_fa( fa_ix ),
  matl_val       number(14,2),  /* totals from detail */
  adj_amt        number(14,2),  /* totals from detail */
  supp_tot_amt   number(14,2),  /* totals from detail */
  ptax_amt       number(14,2),  /* totals from detail */
  stax_ix        number(18,0)  constraint tr_pt_spblps_F8
                                 references df_pt_stax( stax_ix ),
  stax_dep       number(14,2),
  narration      varchar2(2000)
)
/
grant all on tr_pt_spblps to min_user  
/
create table log_tr_pt_spblps
( min_muid       number        default UID,
  min_mudt       date          default sysdate,
  min_mseq       number(18,0),
  min_uid        number,
  min_udt        date,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  notes          varchar2(500),
  co_ix          number(18,0),
  site_ix        number(18,0),
  spblps_ix      number(18,0),
  ref_no	 varchar2(15),
  doc_dt	 date,
  supp_ix        number(18,0),
  pb_ix          number(18,0),
  ac_ix_purc     number(18,0),
  fa_ix          number(18,0),
  matl_val       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  stax_ix        number(18,0),
  stax_dep       number(14,2),
  narration      varchar2(2000)
)
/
create or replace trigger tr_pt_spblps_aud
after update or delete
on tr_pt_spblps
for each row
begin
  insert into log_tr_pt_spblps
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    notes, co_ix, site_ix, spblps_ix, ref_no,
    doc_dt, supp_ix, pb_ix, ac_ix_purc, fa_ix,  matl_val, adj_amt, 
    supp_tot_amt, ptax_amt, stax_ix, stax_dep, narration
  )
values
  ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid,
    :old.min_stat, :old.notes, :old.co_ix, :old.site_ix,
    :old.spblps_ix, :old.ref_no, :old.doc_dt, :old.supp_ix,
    :old.pb_ix, :old.ac_ix_purc, :old.fa_ix, :old.matl_val, :old.adj_amt, 
    :old.supp_tot_amt, :old.ptax_amt, :old.stax_ix, :old.stax_dep,
    :old.narration );
end;
/
--
create table tr_pt_spblps_detl
( spblps_ix      number(18,0)  not null constraint tr_pt_spblps_detl_F1
                                 references tr_pt_spblps( spblps_ix ),
  spblps_detl_ix number(18,0)  constraint tr_pt_spblps_detl_pk primary key,
  spmrin_detl_ix number(18,0)  not null constraint tr_pt_spblps_detl_F2 
                                 references tr_pt_spmrin_detl( spmrin_detl_ix ),
  matl_val       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  narration      varchar2(2000), 
  slno           number(5,0),
     constraint tr_pt_spblps_detl_U1 unique ( spmrin_detl_ix )
)
/
grant all on tr_pt_spblps_detl to min_user
/
create index tr_pt_spblps_detl_i1 on tr_pt_spblps_detl( spblps_ix )
/
create table log_tr_pt_spblps_detl
( min_mseq       number(18,0),
  spblps_ix      number(18,0),
  spblps_detl_ix number(18,0),
  spmrin_ix      number(18,0),
  spmrin_detl_ix number(18,0),
  matl_val       number(14,2),
  adj_amt        number(14,2),
  supp_tot_amt   number(14,2),
  ptax_amt       number(14,2),
  narration      varchar2(2000),
  slno           number(5,0)
)
/
create or replace trigger tr_pt_spblps_detl_aud
after update or delete
on tr_pt_spblps_detl
for each row
begin
  insert into log_tr_pt_spblps_detl
  ( min_mseq, spblps_ix, spblps_detl_ix,
    spmrin_detl_ix, matl_val, adj_amt, supp_tot_amt,
    ptax_amt, narration, slno )
  values
  ( seq_site.nextval, :old.spblps_ix, :old.spblps_detl_ix,
    :old.spmrin_detl_ix, :old.matl_val,
    :old.adj_amt, :old.supp_tot_amt, :old.ptax_amt,
    :old.narration, :old.slno );
end;
/

alter table tr_pt_sppurc_detl add(
	amd_no   	varchar2(15), 	
	amd_date 	date,
	amdmnt_ix	number(18,0))
/


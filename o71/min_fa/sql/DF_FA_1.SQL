--
drop table tr_fa
/
drop table log_tr_fa
/
create table tr_fa
(  min_uid   number      default UID,
   min_udt   date        DEFAULT sysdate,
   min_mid   varchar2(50),
   min_stat  varchar2(50),
   fa_ix     number(18,0)      constraint tr_fa_PK primary key,
   co_ix     number(18,0)      not null constraint tr_fa_F1 references df_co( co_ix ),
   site_ix   number(18,0)      not null constraint tr_fa_F2 references df_site( site_ix ),
   pb_ix     number(18,0)      not null constraint tr_fa_F3 references df_pb( pb_ix ),
   ref_no    varchar2(15),
   fa_date   date              NOT NULL,
   narration varchar2(2000),
   notes     varchar2(500)
)
/
grant all on tr_fa to min_user
/
create table min_log.tr_fa
(  min_muid   number default UID,
   min_mudt   date   default SYSDATE,
   min_mseq   number(18,0),
   min_uid   number,
   min_udt   date,
   min_mid   varchar2(50),
   min_stat  varchar2(50),
   fa_ix     number(18,0),
   co_ix     number(18,0),
   site_ix   number(18,0),
   pb_ix     number(18,0),
   ref_no    varchar2(15),
   fa_date   date,
   narration varchar2(2000),
   notes     varchar2(500)
)
/
create or replace trigger tr_fa_aud
after update or delete
on tr_fa
for each row
begin
  insert into min_log.tr_fa
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      fa_ix, co_ix, site_ix, pb_ix, ref_no, 
      fa_date, narration, notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.fa_ix, :old.co_ix, :old.site_ix, :old.pb_ix, :old.ref_no, 
      :old.fa_date, :old.narration, :old.notes  );
end;
/
--
drop table tr_fa_detl 
/
drop table min_log.tr_fa_detl 
/
create table tr_fa_detl
(  fa_ix	number(18,0) 	not null constraint tr_fa_detl_f1 references tr_fa( fa_ix ),
   fa_detl_ix	number(18,0) 	constraint tr_fa_detl_pk Primary key,
   ac_ix	number(18,0) 	NOT NULL constraint tr_fa_detl_F2 references df_ac( ac_ix ),
   drcr		char    NOT NULL ,
   amt		number(18,2) NOT NULL ,
   narration	varchar2(2000),
   notes	varchar2(500),
   cq_no	varchar2(20)  ,
   cq_clg_dt	date,
   adj_id	number(18,0),
   orig_adj_id  number(18,0),
   print_summary varchar2(50),
   slno         number(5,0)
   dept_ix	number(18,0) constraint tr_fa_detl_F3 references df_dept( dept_ix ),
)  
/
grant all on tr_fa_detl to min_user
/
create index tr_fa_detl_i1 on tr_fa_detl( fa_ix )
/
create index tr_fa_detl_i2 on tr_fa_detl( ac_ix )
/
--
create table min_log.tr_fa_detl
(  min_mseq     number not null,
   fa_ix	number(18,0),
   fa_detl_ix	number(18,0),
   ac_ix	number(18,0),
   drcr		char,
   amt		number(18,2),
   narration	varchar2(2000),
   notes	varchar2(500),
   cq_no	varchar2(20),
   cq_clg_dt	date,
   adj_id	number(18,0),
   orig_adj_id  number(18,0),
   print_summary varchar2(50),
   slno         number(5,0)
)
/
create or replace trigger tr_fa_detl_aud
after update or delete
on tr_fa_detl
for each row
begin
  insert into min_log.tr_fa_detl
    ( min_mseq, fa_ix, fa_detl_ix, ac_ix, drcr, amt, 
      narration, notes, cq_no, cq_clg_dt, adj_id, 
      orig_adj_id, print_summary, slno )
  values
    ( seq_site.nextval, :old.fa_ix, :old.fa_detl_ix, 
      :old.ac_ix, :old.drcr, :old.amt, 
      :old.narration, :old.notes, :old.cq_no, :old.cq_clg_dt, :old.adj_id, 
      :old.orig_adj_id, :old.print_summary, :old.slno );
end;
/

create table df_dept
(  min_uid   number      default UID,
   min_udt   date        DEFAULT sysdate,
   min_mid   varchar2(50),
   min_stat  varchar2(50),
   dept_ix   number(18,0)      constraint df_dept_PK primary key,
   dept_cd   varchar2(50),
   dept_title   varchar2(250)	
)
/
grant all on df_dept to min_user
/

create table df_pbgroup
( min_uid   		number(18,0)  default UID,
  min_udt   		date          DEFAULT sysdate,
  min_mid   		varchar2(50),
  min_stat  		varchar2(50),
  pbgroup_ix		number(18,0) constraint df_pbgroup_PK primary key,
  pbgroup_title	varchar2(50),
  incl_all  		char(1),
  notes				varchar2(50)
)
/
grant all on df_pbgroup to min_user
/
create table df_pbgr
( pbgr_ix			number(18,0) constraint df_pbgr_PK primary key,
  pbgroup_ix		number(18,0) not null 
						constraint df_pbgr_F1
						references df_pbgroup( pbgroup_ix ),
  slno				number(5,0),	
  pb_ix				number(18,0) not null 
						constraint df_pbgr_F2
						references df_pb( pb_ix )
)
/
grant all on df_pbgr to min_user
/
create index df_pbgr_I1 on df_pbgr( pbgroup_ix )
/

create table df_deptgroup
( min_uid   		number(18,0)  default UID,
  min_udt   		date          DEFAULT sysdate,
  min_mid   		varchar2(50),
  min_stat  		varchar2(50),
  deptgroup_ix		number(18,0) constraint df_deptgroup_PK primary key,
  deptgroup_title	varchar2(50),
  incl_all  		char(1),
  notes				varchar2(50)
)
/
grant all on df_deptgroup to min_user
/
create table df_deptgr
( deptgr_ix			number(18,0) constraint df_deptgr_PK primary key,
  deptgroup_ix		number(18,0) not null 
						constraint df_deptgr_F1
						references df_deptgroup( deptgroup_ix ),
  slno				number(5,0),	
  dept_ix			number(18,0) not null 
						constraint df_deptgr_F2
						references df_dept( dept_ix )
)
/
grant all on df_deptgr to min_user
/
create index df_deptgr_I1 on df_deptgr( deptgroup_ix )
/


create table df_pb_dept
( min_uid   		number(18,0)  default UID,
  min_udt   		date          DEFAULT sysdate,
  min_mid   		varchar2(50),
  min_stat  		varchar2(50),
  pb_dept_ix		number(18,0) constraint df_pb_dept_PK primary key,
  pb_ix				number(18,0) not null constraint df_pb_dept_F1
						references df_pb( pb_ix ),
  dept_ix			number(18,0) not null constraint df_pb_dept_F2
						references df_dept( dept_ix ),
  notes				varchar2(250)
)
/
grant all on df_pb_dept to min_user
/
create unique index df_pb_dept_I1 on df_pb_dept( pb_ix )
/
create index df_pb_dept_I2 on df_pb_dept( dept_ix )
/



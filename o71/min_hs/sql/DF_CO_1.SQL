/* 
    Company Table
    SM 10.1.97
*/

drop table df_co
/
drop table min_log.df_co
/
Create table df_co
( min_uid    number        default UID,   
  min_udt    date          default SYSDATE,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  co_ix      number(18,0)        constraint co_ix_PK primary key,  
  co_cd      char(15)      constraint company_code_U1 unique,
  co_title   varchar2(50)  not null,
  address    varchar2(200),
  notes      varchar2(500)
)
/
grant all on df_co to min_user
/
create table min_log.df_co
( min_muid   number	default UID,
  min_mudt   date	default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,   
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  co_ix      number(18,0),  
  co_cd      char(15),
  co_title   varchar2(50),
  address    varchar2(200),
  notes      varchar2(500)
)
/
create or replace trigger df_co_aud
after update or delete
on df_co
for each row
begin
  insert into min_log.df_co
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      co_ix, co_cd, co_title, address, notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.co_ix, :old.co_cd, :old.co_title, :old.address, :old.notes );
end;
/

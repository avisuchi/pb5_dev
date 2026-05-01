/*
account head
 SM 16.4.97
*/
drop table df_ac
/
drop table min_log.df_ac
/
Create table df_ac
( min_uid    number        default UID,   
  min_udt    date          default SYSDATE,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  ac_ix      number(18,0)  constraint df_ac_PK primary key,  
  ac_cd      char(15)      constraint ac_cd_upper_case check( ac_cd = upper( ac_cd ) ),
  ac_title   varchar2(50)  not null,
  address    varchar2(200),
  notes      varchar2(500),
  ac_type    varchar2(10)
)
/
grant all on df_ac to min_user
/
create table min_log.df_ac
( min_muid   number default UID,
  min_mudt   date   default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,   
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  ac_ix      number(18,0),  
  ac_cd      char(15),
  ac_title   varchar2(50),
  address    varchar2(200),
  notes      varchar2(500),
  ac_type    varchar2(10)
)
/
create or replace trigger df_ac_aud
after update or delete
on df_ac
for each row
begin
  insert into min_log.df_ac
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      ac_ix, ac_cd, ac_title, address, notes, ac_type )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.ac_ix, :old.ac_cd, :old.ac_title, 
      :old.address, :old.notes, :old.ac_type  );
end;
/

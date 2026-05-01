/*
 Prime Book
 SM 16.4.97

 references df_ac
*/
drop table df_pb
/
drop table min_log.df_pb
/
Create table df_pb
( min_uid    number        default UID,   
  min_udt    date          default SYSDATE,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  pb_ix      number(18,0)  constraint df_pb_PK primary key,  
  pb_cd      char(15)      constraint pb_cd_upper_case check( pb_cd = upper( pb_cd ) ),
  pb_title   varchar2(50)  not null,
  pb_type    varchar2(10),
  ac_ix      number(18,0)  constraint df_pb_F1 references df_ac( ac_ix ),  
  notes      varchar2(500)
)
/
grant all on df_pb to min_user
/
create table min_log.df_pb
( min_muid   number default UID,
  min_mudt   date   default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,   
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  pb_ix      number(18,0),  
  pb_cd      char(15),
  pb_title   varchar2(50),
  pb_type    varchar2(10),
  ac_ix      number(18,0),  
  notes      varchar2(500)
)
/
create or replace trigger df_pb_aud
after update or delete
on df_pb
for each row
begin
  insert into min_log.df_pb
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      pb_ix, pb_cd, pb_title, pb_type, ac_ix, notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.pb_ix, :old.pb_cd, :old.pb_title, 
      :old.pb_type, :old.ac_ix, :old.notes  );
end;
/

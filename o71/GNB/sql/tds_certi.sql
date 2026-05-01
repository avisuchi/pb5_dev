drop table min.tr_tds;
drop table min.df_tds_certi_type;

alter table min.df_gnb_cont add(it_pan			varchar2(100));
alter table min.df_gnb_cont add(type 			varchar2(100));

create table min.df_tds_certi_type
( min_uid    		number        default UID,
  min_udt    		date          DEFAULT sysdate,
  min_mid    		varchar2(50),
  min_stat   		varchar2(50),
  certi_ix    		number(18,0)  constraint df_tds_certi_type_PK primary key,
  certi_cd    		char(15)      constraint df_certie_cd_up_case
                              check( certi_cd = upper( certi_cd ) ),
  certi_title 		varchar2(50)  not null,
  tds_rt     		number(6,2),
  certi_heading   varchar2(2000),
  notes      		varchar2(500)
)
;
grant all on min.df_tds_certi_type to min_user
;


create table min.tr_tds
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  tds_ix     number(18,0)  constraint tr_tds_PK primary key,
  tds_no     varchar2(50) ,
  co_ix		 number(18,0) not null constraint tr_tds_co_ix
									references min.df_co( co_ix ),
  acyear_ix	  number(18,0) not null constraint tr_tds_acyear_ix
									references min.df_acyear( acyear_ix ),
  certi_ix   number(18,0) not null constraint tr_tds_certi_ix
									references min.df_tds_certi_type( certi_ix ),
  party_ix   number(18,0) not null constraint tr_tds_party_ix
									references min.df_gnb_cont( cont_ix ),
  cr_date	 date,
  cr_amt		 number(10,2),
  tds_rt     number(6,2),
  tds_amt	 number(10,2),
  challan_no varchar2(25),
  challan_dt date,
  issue_dt   date,
  dep_bank	 varchar2(50),  
  notes      varchar2(500)
)
;
grant all on min.tr_tds to min_user
;



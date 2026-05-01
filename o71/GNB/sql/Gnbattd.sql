drop table tr_timoff;

create table tr_timoff
( min_uid		number 		 default uid,
  min_udt		date			 default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  timoff_ix		number(18,0) constraint tr_timoff_PK primary key,
  mech_ix		number(18,0) constraint tr_timoff_F1 
					references df_gnb_mech( mech_ix ),  
  co_ix 			number(18,0) constraint tr_timoff_F2 
					references df_co( co_ix ),  
  work_date		date,
  in_dtm 		date,
  out_dtm		date,
  mech_all		varchar2(1)
);

grant all on tr_timoff to min_user
;

create unique index timeoffice_record_exists on tr_timoff(work_date,mech_ix)
;


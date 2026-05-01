drop table df_acgr
/
create table df_acgr
( acgr_ix      number(18,0) constraint df_acgr_PK primary key,
  print_pos    number(4,0),
  acgr_title   varchar2(50),
  acgr_type    varchar2(50),
  par_acgr_ix  number(18,0) constraint df_acgr_f1
                              references df_acgr( acgr_ix ),
  root_acgr_ix number(18,0),
  ac_ix        number(18,0) constraint df_acgr_f2
                              references df_ac( ac_ix ),
  subleg_flg   varchar2(5),
  all_ac_reqd  varchar2(5)  
)
/
grant all on df_acgr to min_user
/

create table d$_acgr_range
(	session_id			number(18,0),
	acgr_ix			   number(18,0),
	ac_ix				   number(18,0),
	unique_val			varchar2(60)
)
/
grant all on d$_acgr_range to min_user
/


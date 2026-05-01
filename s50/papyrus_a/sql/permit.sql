drop table min.df_permit
;
create table min.df_permit
( min_uid	varchar(50) default current user,
  min_mid	varchar(50),
  min_stat	varchar(50),
  permit_ix	numeric(18,0) primary key,
  permit_no	varchar(100),
  tot_short_qty	numeric(14,2),
  permit_dt date,
  chk_post  varchar(100),
  chk_dt    date,
  tot_qty	numeric(14,2),
  tot_amt	numeric(14,2)
)
;
grant all on min.df_permit to min_user
;

drop table min.df_permit_detl
;
create table min.df_permit_detl
( min_uid	varchar(50) default current user,
  min_mid	varchar(50),
  min_stat	varchar(50),
  permit_ix	numeric(18,0) references min.df_permit( permit_ix ),	
  permit_detl_ix	numeric(18,0) primary key,
  inchal_ix	numeric(18,0) references min.tr_inchal_st( inchal_ix ),	
  inv_no		varchar(100),
  qty	numeric(14,2),
  amt	numeric(14,2),
  slno numeric(7,0),
  short_qty	numeric(14,2)

 )
;
grant all on min.df_permit_detl to min_user
;
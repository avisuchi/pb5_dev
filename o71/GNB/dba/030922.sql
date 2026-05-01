create table df_gnb_mjrclm
( min_uid	number	default UID,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  mjrclm_ix	number(18,0) constraint df_gnb_mjrclm_PK primary key,
  srv_type	varchar2(30), 
  mjrclm_amt number(12,2),
  from_dt	date
  )  	
;

grant all on df_gnb_mjrclm to min_user
;

create table df_gnb_modl_labr_rt
(min_uid	number	default UID,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  modl_labr_rt_ix number(18,0) constraint df_gnb_modl_labr_rt_PK primary key,
  model_ix number(18,0) ,
  labr_ix number(18,0),
  amt number(12,2),
  rate_type varchar2(30),
  from_dt date
);

grant all on df_gnb_modl_labr_rt to min_user
;


//Adding columns to table "tr_gnb_v_vhbl"

alter table tr_gnb_v_vhbl add(
dely_chrgs number(12,2),
inexp_amt number(12,2),
inexp_coll_amt number(12,2),
treg_amt number(12,2),
treg_coll_amt number(12,2),
fuel_chrgs number(12,2),
insu_coll_amt number(12,2),
other_pybl_amt number(12,2),
tds_ded_amt number(12,2),
tds_dep_dt date
);
//recreating the views 

drop view vtr_gnb_v_sale_detl
;
drop view vtr_gnb_v_purc_detl
;
drop view vtr_gnb_v_sale
;
drop view vtr_gnb_v_purc


create view vtr_gnb_v_purc
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('P','D')
;
grant all on vtr_gnb_v_purc to min_user
;

create view vtr_gnb_v_sale
as
select * from min.tr_gnb_v_vhbl
	where doc_type in ('S','D')
;
grant all on vtr_gnb_v_sale to min_user
;
			
create view vtr_gnb_v_purc_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('P','D')
;
grant all on vtr_gnb_v_purc_detl to min_user
;

create view vtr_gnb_v_sale_detl
as
select * from min.tr_gnb_v_vhbl_detl
	where doc_type in ('S','D')
;
grant all on vtr_gnb_v_sale_detl to min_user
;
			

//updating sqls


update min.tr_gnb_rjob_labr set notes = ''
where rjob_labr_ix in (6005830430,6005830423,6005830420,6004526981)
commit;

update min.tr_gnb_rjob_work set work_dt = trunc(from_dtm)
where work_dt is null;
commit;


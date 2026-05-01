drop table min.df_gnb_labr_rt;

create table min.df_gnb_labr_rt
( min_uid    	varchar(50)        	default current user,
  min_udt    	date          			default current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  labr_rt_ix   numeric(18,0)  ,
  labr_ix		numeric(18,0) 	not null
					references min.df_gnb_labr( labr_ix ),  
  labr_rt_type varchar(15)   ,  
  from_dt    	date	not null,
  notes      	varchar(500),  
  primary key 	(labr_rt_ix)
)
grant all on min.df_gnb_labr_rt to min_user
;

drop table min.df_gnb_labr_rt_detl;

create table min.df_gnb_labr_rt_detl
( labr_rt_ix   	numeric(18,0) references min.df_gnb_labr_rt( labr_rt_ix )  ,
  labr_rt_detl_ix numeric(18,0),
  labr_ix			numeric(18,0) 	not null
						references min.df_gnb_labr( labr_ix ),
  slno				numeric(5,0), 
  labr_rt_type 	varchar(15)   ,  
  from_dt    		date not null,
  modelgrp_ix		numeric(18,0)	
						references min.df_gnb_modelgrp( modelgrp_ix ),
  rate				numeric(12,2),
  notes      		varchar(500),  
  primary key 	(labr_rt_detl_ix)
)
grant all on min.df_gnb_labr_rt_detl to min_user
;

alter table min.df_gnb_cust add(sp_rt_type varchar(15),labr_rt_type varchar(15));

alter table min.tr_gnb_rjob_labr add rot_hrs			numeric(12,2);

alter table min.df_py_emp delete foreign key df_py_emp_f1;

alter table min.df_py_emp modify codept_ix numeric(18,0) null;



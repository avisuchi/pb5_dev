create table df_gnb_modelgrp
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  modelgrp_ix  number(18,0)  	constraint df_gnb_modelgrp_PK primary key,
  modelgrp_cd  char(10)      	constraint df_gnb_modelgrp_cd_upper_case 
                           	check( modelgrp_cd = upper( modelgrp_cd ) )
										constraint df_gnb_modelgrp_U1 unique,
  modelgrp_title 	varchar2(50),
  modelgrp_type	varchar2(10),
  notes			varchar2(250)
)	
;
grant all on df_gnb_modelgrp to min_user
;

create table df_gnb_labr_hrs
( 	labr_ix			number(18,0) 	not null 
											constraint df_gnb_labr_hrs_F1 
											references df_gnb_labr( labr_ix ),  
  	labr_hrs_ix		number(18,0) 	constraint df_gnb_labr_hrs_PK primary key,
  	slno									number(4,0), 
	modelgrp_ix		number(18,0)	constraint df_gnb_labr_hrs_F2 
											references df_gnb_modelgrp( modelgrp_ix ),  
	our_hrs			number(7,2),
	mf_hrs			number(7,2)
)
;
create index df_gnb_labr_hrs_I1 on df_gnb_labr_hrs( labr_ix )
;
	
grant all on df_gnb_labr_hrs to min_user
;

alter table min.df_gnb_model add
(
	modelgrp_ix		number(18,0)	
	constraint df_gnb_model_F2 
	references df_gnb_modelgrp( modelgrp_ix )
)  
;
	
alter table min.df_gnb_labr add
(
	mf_labr_cd				varchar2(20)
)
;

alter table min.tr_gnb_rjob_allot add
(
	eff_factor				number(7,2) 
)			
;
alter table min.tr_gnb_rjob_work add
(
	eff_factor				number(7,2) 
)			
;

alter table min.tr_gnb_rjob_qc add
(
	fault_mech_ix	number(18,0)
	constraint tr_gnb_rjob_qc_F3
	references df_gnb_mech( mech_ix ),
	fault_rjob_labr_ix	number(18,0)
	constraint tr_gnb_rjob_qc_F4
	references tr_gnb_rjob_labr( rjob_labr_ix )
)
;


alter table min.df_gnb_model add
(
	modelgrp_ix		number(18,0)			constraint df_gnb_model_F2 
	references df_gnb_modelgrp( modelgrp_ix )
)  
;

alter table min.tr_gnb_sppu_lpur_detl add
(
	rjob_req_ix		number(18,0),
	req_msg			varchar2(100),
	iss_dtm			date
)
;
alter table tr_gnb_sppu_lpur_detl add
	constraint tr_gnb_sppu_lpur_detl_f4
	foreign key ( rjob_req_ix ) 
	references tr_gnb_rjob_req( rjob_req_ix )
;
create index tr_gnb_sppu_lpur_detl_i3 on min.tr_gnb_sppu_lpur_detl( rjob_req_ix )
; 

	

create index tr_gnb_rjob_anly_I1 on tr_gnb_rjob_anly( rjob_ix )
;
create index tr_gnb_rjob_labr_I1 on tr_gnb_rjob_labr( rjob_ix )
;
create index tr_gnb_rjob_labr_I2 on tr_gnb_rjob_labr( rjob_anly_ix )
;
create index tr_gnb_rjob_allot_I1 on tr_gnb_rjob_allot( rjob_ix )
;
create index tr_gnb_rjob_allot_I2 on tr_gnb_rjob_allot( rjob_labr_ix )
;
create index tr_gnb_rjob_req_I1 on tr_gnb_rjob_req( rjob_ix )
;
create index tr_gnb_rjob_req_I2 on tr_gnb_rjob_req( item_ix )
;
create index tr_gnb_rjob_work_I1 on tr_gnb_rjob_work( rjob_ix )
;
create index tr_gnb_rjob_work_I2 on tr_gnb_rjob_work( rjob_labr_ix )
;
create index tr_gnb_rjob_qc_I1 on tr_gnb_rjob_qc( rjob_ix )
;
create index tr_gnb_rjob_gp_I1 on tr_gnb_rjob_gp( rjob_ix )
;
create index df_gnb_labr_hrs_I1 on df_gnb_labr_hrs( labr_ix )
;


alter table min.tr_gnb_w_wsbl add
(	
	srvtax_perc					number(6,2),
	srvtax_amt					number(12,2)
)
;

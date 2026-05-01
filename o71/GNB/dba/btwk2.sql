// alterations to existing tables ( previous modules )

//alter table tr_gnb_spchbl_detl drop	constraint tr_gnb_spchbl_detl_f11
//;
//alter table min.df_gnb_rjob drop constraint tr_gnb_rjob_F11 
//;

alter table min.df_gnb_labr add
(
	our_hrs				number(7,2),	
	mf_hrs				number(7,2)
)
;

alter table df_gnb_rjob add
( 	rjob_dtm 	date,
	mech_ix		number(18,0) ,
	is_active	char(1)
)
;

alter table df_gnb_rjob add
	constraint tr_gnb_rjob_F11 
	foreign key (mech_ix) 
	references df_gnb_mech( mech_ix )
;

create index df_gnb_rjob_i11 on min.df_gnb_rjob( is_active, rjob_ix )
;

alter table tr_gnb_spch add
(
	iss_dtm			date
)
;

alter table tr_gnb_spchbl_detl add
(
	rjob_req_ix		number(18,0),
	canc_qnty		number(18,4),
	req_msg			varchar2(100),
	canc_reason		varchar2(10),
	is_canc			char(1)
)
;
alter table tr_gnb_spchbl_detl add
	constraint tr_gnb_spchbl_detl_f11
	foreign key ( rjob_req_ix ) 
	references tr_gnb_rjob_req( rjob_req_ix )
;
create index tr_gnb_spchbl_detl_i2 on min.tr_gnb_spchbl_detl( rjob_req_ix )
; 

alter table min.df_gnb_model add
(
	modelgrp_ix		number(18,0)	
)  
;

alter table df_gnb_model add
	constraint df_gnb_model_F2 
	foreign key ( modelgrp_ix ) 
	references df_gnb_modelgrp( modelgrp_ix )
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

	
alter table min.df_gnb_labr add
(
	mf_labr_cd				varchar(20)
)
;


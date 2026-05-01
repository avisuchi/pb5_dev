//
//	Workshop Job Billing 
//
////drop table di_gnb_w_wsbl_type
////;
////drop table tr_gnb_w_fsc_detl
////;
////drop table tr_gnb_w_fsc
////;
////drop table tr_gnb_w_wsbl_claim
////;
////drop table tr_gnb_w_wsbl_itdetl
////;
////drop table tr_gnb_w_wsbl_lbdetl
////;
////drop table tr_gnb_w_wsbl
////;
////drop table tr_gnb_w_sublet_detl
////;
////drop table tr_gnb_w_sublet
////;
////drop table df_gnb_rjob
////;
////drop table df_gnb_cont
////;
////drop table df_gnb_labr_hrs
////;
////drop table df_gnb_labr
////;
////drop table df_gnb_chas
////;
////drop table df_gnb_model
////;
////drop table df_gnb_modelgrp
////;
////drop table min.df_gnb_key_cust
////;

create table min.df_gnb_key_cust
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  key_cust_ix   	number(18,0)  	constraint df_gnb_key_cust_PK primary key,
  key_cust_cd varchar2(50),
  key_cust_title varchar2(250),
  dt_of_brth date,
  dt_of_anv date
)
;
grant all on min.df_gnb_key_cust to min_user 
;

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

create table df_gnb_model
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  model_ix    number(18,0)  constraint df_gnb_model_PK primary key,
  model_cd    char(15)      constraint df_gnb_model_cd_upper_case 
                            check( model_cd = upper( model_cd ) )
									 constraint df_gnb_model_U1 unique,
  model_title varchar2(50)  not null
									 constraint df_gnb_model_U2 unique,
  mf_ix       number(18,0)  not null constraint df_gnb_model_F1 
                            references df_gnb_mf( mf_ix ),
  veh_type	  char(10),
  fs_km1		  number(18),
  fs_km2      number(18),
  description varchar2(500),
  modelgrp_ix		number(18,0)	
  constraint df_gnb_model_F2 
  references df_gnb_modelgrp( modelgrp_ix )
)	
;
grant all on df_gnb_model to min_user
;

create table df_gnb_chas
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  chas_ix    number(18,0)  constraint df_gnb_chas_PK primary key,
  chas_no	 varchar2(50)  not null constraint df_gnb_chas_U1 unique,
  model_ix   number(18,0)  constraint df_gnb_chas_F1 
                           references df_gnb_model( model_ix ),
  eng_no		 varchar2(50),
  cust_title varchar2(50),
  address    varchar2(200),
  cust_type  varchar2(50), //STU/Private/Project
  reg_no     varchar2(50),
  reg_dt     date,
  vhbl_co_ix number(18,0)  constraint df_gnb_chas_F2 
                           references df_co( co_ix ),
  vhbl_ix	 number(18,0), // to be used later
  inv_no		 varchar2(50),
  inv_dt	    date,
  dealer		 varchar2(50),
  dealer_cd	 varchar2(20),
  notes		 varchar2(200),
  chas_slno_2		varchar2(50),
  dealer_inv_no	varchar2(50),
  dealer_inv_dt	date,
  key_cust_ix 	number(18,0) 
		constraint df_gnb_chas_F3 
		references min.df_gnb_key_cust( key_cust_ix ),
 dely_dt 		date
)
;				
grant all on df_gnb_chas to min_user
;

create table df_gnb_labr
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  labr_ix    number(18,0)  constraint df_gnb_labr_PK primary key,
  labr_cd    char(15)      constraint df_gnb_labr_cd_upper_case 
                               check( labr_cd = upper( labr_cd ) ),
  labr_title varchar2(500)  not null,
  cost_grp	 varchar2(25),
  for_principal	char(1),		// Y/N	
  time_hrs			number(5),
  time_min			number(2),
  our_hrs			number(7,2),	
  mf_hrs			number(7,2),
  mf_labr_cd		varchar2(20),
  mojor_unit 		varchar2(200),
  oh_yn 			char (1)
)
;
grant all on df_gnb_labr to min_user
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


create table df_gnb_cont
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  cont_ix    number(18,0)  constraint df_gnb_cont_PK primary key,
  cont_cd    char(15)      constraint df_gnb_cont_cd_upper_case 
                               check( cont_cd = upper( cont_cd ) ),
  cont_title varchar2(50)  not null,
  address    varchar2(200),
  ac_ix      number(18,0)  not null constraint df_gnb_cont_F1 
                                references df_ac( ac_ix ),
  labr_ix    number(18,0)  constraint df_gnb_cont_F2 
                                references df_gnb_labr( labr_ix )
)
;
grant all on df_gnb_cont to min_user
;

create table df_gnb_rjob
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  rjob_ix    number(18,0)  constraint df_gnb_rjob primary key,
  rjob_no    varchar2(50),
  doc_dt     date,
  cust_ix    number(18,0)  not null constraint tr_gnb_rjob_f1
			      references df_gnb_cust( cust_ix ),
  co_ix      number(18,0)  not null constraint tr_gnb_rjob_f2
                               references df_co( co_ix ),
  site_ix    number(18,0)  not null constraint tr_gnb_rjob_f3
                               references df_site( site_ix ),
  cust_title varchar2(50),
  address    varchar2(200),
  reg_no     varchar2(50),
  reg_dt     date,
  eng_no     varchar2(50),
  eng_model  varchar2(50),
  chas_no    varchar2(50),
  chas_model varchar2(50),
  kms        number(10,0),
  rjob_desc  varchar2(2000),
  cust_ordno varchar2(50),
  cust_orddt date,
  rjob_type  varchar2(15),
  warr_ordno varchar2(50),
  cmpl_dt    date,
  sale_dt    date,
  unit_slno  varchar2(50),      
  notes      varchar2(500),
  chas_ix    number(18,0)  constraint tr_gnb_rjob_f4
			      references df_gnb_chas( chas_ix ),
  mf_ix      number(18,0)  constraint tr_gnb_rjob_f5
                            references df_gnb_mf( mf_ix ),
  kms_per_day				number(7,2),
  supp_complain_cd		varchar2(10),
  aggr_spec			varchar2(20),
  fault_cd			varchar2(20),
  rjob_dtm 			date,
  mech_ix			number(18,0) 
				constraint tr_gnb_rjob_F11 
				references df_gnb_mech( mech_ix ),
  is_active			char(1),
 aggr_spec 		varchar2(2000)
)
;

grant all on df_gnb_rjob to min_user
;
create index df_rjob_i1 on min.df_gnb_rjob( doc_dt )
;
create index df_gnb_rjob_i11 on min.df_gnb_rjob( is_active, rjob_ix )
;

create table tr_gnb_w_sublet
( min_uid		number default uid,
  min_udt		date	default sysdate,
  min_mid		varchar2(50),
  min_stat		varchar2(50),
  sublet_ix		number(18,0) constraint tr_gnb_w_sublet_PK primary key,
  co_ix			number(18,0) constraint tr_gnb_w_sublet_F1 
					references df_co( co_ix ),  
  ref_no			varchar2(15),
  bl_pass_dt	date,
  wo_dt	date,
  cont_ix		number(18,0) constraint tr_gnb_w_sublet_F2
  					references df_gnb_cont( cont_ix ),
  cont_chal_no	varchar2(25),
  cont_chal_dt	date,
  cont_bl_no	varchar2(25),
  cont_bl_dt	date,
  cash_cont_name	varchar2(50),
  cash_cont_add	varchar2(200),
  pb_ix			number(18,0)  constraint tr_gnb_w_sublet_F3
					references df_pb( pb_ix ),
  ac_ix_purc	number(18,0)  constraint tr_gnb_w_sublet_F4
               references df_ac( ac_ix ),
  fa_ix			number(18,0)  constraint tr_gnb_w_sublet_F5
               references tr_fa( fa_ix ),
  labr_chg		number(14,2),  
  adj_desc1		varchar2(50),
  adj_amt1	   number(14,2),
  bill_value	number(14,2),
  narration		varchar2(2000),
  notes			varchar2(500),
  wo_no			varchar2(25)
)
;
grant all on tr_gnb_w_sublet to min_user
;

create table tr_gnb_w_sublet_detl
( sublet_ix	number(18,0) not null constraint tr_gnb_w_sublet_detl_F1 
				references tr_gnb_w_sublet( sublet_ix ),  
  sublet_detl_ix	number(18,0) constraint tr_gnb_w_sublet_detl_PK primary key,
  slno		number(18,0), 
  labr_ix	number(18,0) constraint tr_gnb_w_sublet_detl_F2 
				references df_gnb_labr( labr_ix ),
  qnty		number(18,4),
  rt			number(14,2),
  amt			number(14,2),
  cost_amt	number(14,2),
  rjob_ix	number(18,0)  constraint tr_gnb_w_sublet_detl_F3
				references df_gnb_rjob( rjob_ix )
)
;
grant all on tr_gnb_w_sublet_detl to min_user
;
create index tr_gnb_w_sublet_detl_I1 on tr_gnb_w_sublet_detl( sublet_ix )
;

create table tr_gnb_w_wsbl
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  wsbl_ix     number(18,0)  constraint tr_gnb_w_wsbl_PK primary key,
  co_ix       number(18,0)  constraint tr_gnb_w_wsbl_F1
                            references df_co( co_ix ),
  wsbl_type	  varchar2(10), 
  wsbl_no     varchar2(15),
  wsbl_dt	  date,
  rjob_ix	  number(18,0)  constraint tr_gnb_w_wsbl_F2
				  references df_gnb_rjob( rjob_ix ),
  pb_ix		  number(18,0)  constraint tr_gnb_w_wsbl_F3
				  references df_pb( pb_ix ),
  fa_ix       number(18,0)  constraint tr_gnb_w_wsbl_F4
              references tr_fa( fa_ix ),
  adj_id				number(18),				
  challan_no      varchar2(50),
  challan_dt      date,
  gate_pass_no    varchar2(50),
  gate_pass_dt 	date,
  tot_labour		number(12,2),
  tot_sublet		number(12,2),
  tot_spares		number(12,2),
  tot_lubricants	number(12,2),
  tot_consumables number(12,2),
  disc_perc			number(6,2),
  disc_amt			number(12,2),
  hnd_perc    		number(6,2),
  hnd_amt    		number(12,2),
  stax_ix       	number(18,0) constraint tr_gnb_w_wsbl_F5
                  references df_gnb_stax( stax_ix ),
  stax_perc			number(6,2),
  stax_amt			number(12,2),
  surc_perc			number(6,2),
  surc_amt			number(12,2),
  ro_amt				number(3,2),
  bill_value	  	number(12,2),
  narration     	varchar2(50),
  notes         	varchar2(500),
  labour_disc_amt	number(12,2),
  sublet_disc_amt	number(12,2),
  spares_disc_amt	number(12,2),
  cust_title 		varchar2(50),
  address    		varchar2(200),  
  cust_ix       	number(18,0) constraint tr_gnb_w_wsbl_F6
                  references df_gnb_cust( cust_ix ),
  estm_no			varchar2(25),
  estm_dt			date,
  hnd_method 		char(1),
  freight_amt		number(12,2),
  excise_perc		number(6,2),
  excise_amt		number(12,2),
  srvtax_perc		number(6,2),
  srvtax_amt		number(12,2),
  bill_dtm 			date
)
;
create index tr_gnb_w_wsbl_I1 on tr_gnb_w_wsbl ( fa_ix )
//	required by Outstanding Statement
;
create index tr_gnb_w_wsbl_I2 on min.tr_gnb_w_wsbl(rjob_ix)
;
grant all on tr_gnb_w_wsbl to min_user
;

create table tr_gnb_w_wsbl_lbdetl
( wsbl_ix	number(18,0) not null constraint tr_gnb_w_wsbl_lbdetl_F1 
				references tr_gnb_w_wsbl( wsbl_ix ),  
  wsbl_lbdetl_ix	number(18,0) constraint tr_gnb_w_wsbl_lbdetl_PK primary key,
  type		number(1,0), // 1=Labour, 2=Sublet
  slno		number(18,0), 
  sublet_detl_ix	number(18,0) constraint tr_gnb_w_wsbl_lbdetl_F2 
				references tr_gnb_w_sublet_detl( sublet_detl_ix ),  
  labr_ix	number(18,0) constraint tr_gnb_w_wsbl_lbdetl_F3 
				references df_gnb_labr( labr_ix ),
  qnty		number(18,4),
  orig_rt	number(14,2),
  adj_perc  number(6,2),  
  net_rt		number(14,2),
  net_amt	number(14,2),
  sales_amt	number(14,2)  
)
;
grant all on tr_gnb_w_wsbl_lbdetl to min_user
;
create index tr_gnb_w_wsbl_lbdetl_I1 on tr_gnb_w_wsbl_lbdetl( wsbl_ix )
; 
create index tr_gnb_w_wsbl_lbdetl_I2 on tr_gnb_w_wsbl_lbdetl( sublet_detl_ix )
; 

create table tr_gnb_w_wsbl_itdetl
( wsbl_ix	number(18,0) not null constraint tr_gnb_w_wsbl_itdetl_F1 
				references tr_gnb_w_wsbl( wsbl_ix ),  
  wsbl_itdetl_ix	number(18,0) constraint tr_gnb_w_wsbl_itdetl_PK primary key,
  type		number(1,0), // 1=Spares, 2=Lubricants, 3=Consumables
  slno		number(18,0), 
  spbl_detl_ix	number(18,0) constraint tr_gnb_w_wsbl_itdetl_F2 
				references tr_gnb_spchbl_detl( spbl_detl_ix ),  
  lpur_detl_ix	number(18,0) constraint tr_gnb_w_wsbl_lpdetl_F3 
				references tr_gnb_sppu_lpur_detl( lpur_detl_ix ),  
  item_ix	number(18,0) constraint tr_gnb_w_wsbl_itdetl_F4 
				references df_item( item_ix ),
  qnty		number(18,4),
  orig_rt	number(14,2),
  adj_perc	number(6,2),
  net_rt		number(14,2),
  net_amt	number(14,2),
  sales_amt	number(14,2),  
  excise_rate	number(6,2)
)
;
grant all on tr_gnb_w_wsbl_itdetl to min_user
;
create index tr_gnb_w_wsbl_itdetl_I1 on tr_gnb_w_wsbl_itdetl( wsbl_ix )
; 
create index tr_gnb_w_wsbl_itdetl_I2 on tr_gnb_w_wsbl_itdetl( lpur_detl_ix )
; 
create index tr_gnb_w_wsbl_itdetl_I3 on tr_gnb_w_wsbl_itdetl( spbl_detl_ix )
; 


create table tr_gnb_w_wsbl_claim
( 	wsbl_ix						number(18,0) not null constraint tr_gnb_w_wsbl_claim_F1 
									references tr_gnb_w_wsbl( wsbl_ix ),  
  	wsbl_claim_ix				number(18,0) constraint tr_gnb_w_wsbl_claim_PK primary key,
	slno							number(2,0),
	stu_pem_cd					varchar2(10),
	within_warr_yn				char(1),
	pdi_done						char(1),
	fs1_done						char(1),
	fs2_done						char(1),
	fs3_done						char(1),
	cust_type					varchar2(4),
	veh_appl						varchar2(4),
	oper_cond					varchar2(4),
	load_carrd					varchar2(20),
	presale_warr_yn			char(1),
	cust_parts_yn				char(1),
	cust_settl_type			varchar2(20),
	dealer_rpt					varchar2(1000),
	parts_sent_to				varchar2(100),
	gc_ref_no					varchar2(25),
	gc_ref_dt					date,
	transporter					varchar2(50),
	fault_cd						varchar2(20),
	unit_slno					varchar2(50),
	supp_complain_cd			varchar2(10),
	kms_per_day					numeric(7,2),
	aggr_spec					varchar2(2000)

)
;
grant all on tr_gnb_w_wsbl_claim to min_user
;
create index tr_gnb_w_wsbl_claim_I1 on tr_gnb_w_wsbl_claim( wsbl_ix )
; 

create table tr_gnb_w_fsc
( min_uid	number default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  fsc_ix		number(18,0) constraint tr_gnb_w_fsc_PK primary key,
  co_ix		number(18,0) constraint tr_gnb_w_fsc_F1 
				references df_co( co_ix ),  
  ref_no		varchar2(15),
  doc_dt		date,
  pb_ix		number(18,0)  constraint tr_gnb_w_fsc_F2
				references df_pb( pb_ix ),
  ac_ix_sale	number(18,0)  constraint tr_gnb_w_fsc_F3
               references df_ac( ac_ix ),
  fa_ix			number(18,0)  constraint tr_gnb_w_fsc_F4
               references tr_fa( fa_ix ),
  cust_ix		number(18,0) constraint tr_gnb_w_fsc_F6
					references df_gnb_cust( cust_ix ),
  narration		varchar2(2000),
  notes			varchar2(500),
  doc_value			number(14,2),
  labour_amt		number(14,2),
  spares_amt		number(14,2),
  lubricants_amt	number(14,2),
  mf_ix 			number(18,0) constraint tr_gnb_w_fsc_F7
					references min.df_gnb_mf(mf_ix)
)
;
grant all on tr_gnb_w_fsc to min_user
;

create table tr_gnb_w_fsc_detl
( fsc_ix			number(18,0) not null constraint tr_gnb_w_fsc_detl_F1 
					references tr_gnb_w_fsc( fsc_ix ),  
  fsc_detl_ix	number(18,0) constraint tr_gnb_w_fsc_detl_PK primary key,
  slno			number(18,0), 
  wsbl_ix		number(18,0) 
					constraint tr_gnb_w_fsc_detl_F2 
					references tr_gnb_w_wsbl( wsbl_ix ),
  fsc_no			varchar2(15),
  fsc_dt			date
)
;
grant all on tr_gnb_w_fsc_detl to min_user
;
create index tr_gnb_w_fsc_detl_I1 on tr_gnb_w_fsc_detl( fsc_ix )
; 
create index tr_gnb_w_fsc_detl_I2 on tr_gnb_w_fsc_detl( wsbl_ix )
; 


create table di_gnb_w_wsbl_type
( slno			number(2),
  cd				varchar2(10) constraint di_gnb_w_wsbl_type_PK primary key,
  title			varchar2(50),
  bill			number(1),
  claim			number(1),
  fa_post		number(1),
  stax			number(1),
  claim_type	char(1),		
  labr_claim	number(1),
  parts_claim	number(1),
  fsc				number(1),
  labour			number(1),	
  sublet			number(1),	
  spares			number(1),	
  lubricants	number(1),	
  consumables	number(1),
  print_dw     varchar2(50)
)
;
grant all on di_gnb_w_wsbl_type to min_user
;

insert into di_gnb_w_wsbl_type values
(00,'SPW',	'Bill:Spare Parts',						1,0,1,1,'' ,0,0,0, 0,0,1,0,0, 'd_prn_wsbl_spw');
insert into di_gnb_w_wsbl_type values
(01,'WKS',	'Bill:Workshop Labour',					1,0,1,0,'' ,0,0,0, 1,1,0,1,1, 'd_prn_wsbl_wks');
insert into di_gnb_w_wsbl_type values
(02,'DN',	'Debit Note (AL)',						1,0,1,0,'' ,0,0,0, 1,1,1,1,1, 'd_prn_wsbl_dn');
insert into di_gnb_w_wsbl_type values
(03,'DN-MM','Debit Note (MM)',						1,0,1,0,'' ,0,0,0, 1,1,1,1,1, 'd_prn_wsbl_dn');
insert into di_gnb_w_wsbl_type values
(10,'CLM-O','Claim: Regular',							0,1,1,0,'O',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(11,'CLM-O-R','Claim: Regular (Refundable)',		0,1,1,0,'O',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(12,'CLM-C','Claim: Ancilliary',						0,1,1,0,'C',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(13,'CLM-C-R','Claim: Ancilliary (Refundable)',	0,1,1,0,'C',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(14,'CLM-L','Claim: Labour',							0,1,1,0,'L',1,0,0, 1,0,0,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(15,'CLM-N','Claim: Modification',					0,1,1,0,'N',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(16,'CLM-K','Claim: Campaign',						0,1,1,0,'K',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(17,'CLM-B','Claim: Campaign without Labour',	0,1,1,0,'B',0,1,0, 0,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(18,'CLM-S','Claim: Spare Parts',					0,1,1,0,'S',0,1,0, 0,0,1,0,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(19,'FSC','Claim: Free Service',						0,1,0,0,'+',0,1,1, 1,0,1,1,0, 'd_warr_claim_form_print');
insert into di_gnb_w_wsbl_type values
(20,'CLM-MM','Claim: Mahindra (Genl)',				0,1,1,0,'G',1,1,0, 1,1,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(90,'P-SPW','Proforma-Spare Parts',					1,0,0,0,'' ,0,0,0, 0,0,1,1,1, 'd_prn_wsbl_spw');
insert into min.di_gnb_w_wsbl_type values
(91,'P-WKS','Proforma-Labour',						1,0,0,0,'' ,0,0,0, 1,1,0,0,0, 'd_prn_wsbl_wks');
commit ;
 	
drop view vdf_rjob_type
;    
// this view vdf_rjob_type is out of use 
// in case any references still exist they should be modified
create view vdf_rjob_type as  
 SELECT 'R' job_id,   
         rpad('Repair',30)job_type
    FROM min.df_co   
	union
  SELECT 'W' job_id,   
         rpad('Warranty',30)job_type
    FROM min.df_co   
	union
  SELECT 'P' job_id,   
         rpad('PDI',30)job_type  
    FROM min.df_co   
	union
  SELECT '1' job_id,   
         rpad('First Free Service',30)job_type  
    FROM min.df_co   
	union
  SELECT '2' job_id,   
         rpad('Second Free Service',30)job_type  
    FROM min.df_co   
   union 
  SELECT '3' job_id,   
         rpad('Third Free Service',30)job_type  
   FROM min.df_co   
  union   
  SELECT '4' job_id,   
         rpad('Fourth Free Service',30)job_type  
   FROM min.df_co   
  union
  SELECT '5' job_id,   
         rpad('Fifth Free Service',30)job_type  
   FROM min.df_co   
   union
  SELECT '6' job_id,   
         rpad('Sixth Free Service',30)job_type  
   FROM min.df_co   
;
grant select on vdf_rjob_type to min_user 
;

drop view vdf_gnb_chas
;
create view vdf_gnb_chas as
select
	cs.chas_ix, 
	cs.chas_no, 
	cs.model_ix, 
	cs.eng_no,
  	decode(sd.vhbl_ix,null,cs.cust_title,cu.vcust_title) as cust_title,
  	decode(sd.vhbl_ix,null,cs.address,cu.address) as address,
	cs.reg_no,
	cs.reg_dt,
	pd.vhbl_ix,
	sd.vhbl_ix as sale_vhbl_ix,
	decode(pd.vhbl_ix,null,cs.inv_no,pd.vhbl_no) as inv_no,
	decode(pd.vhbl_ix,null,cs.inv_dt,pd.vhbl_dt) as inv_dt,
	cs.dealer,
	cs.dealer_cd,
	decode(pd.vhbl_ix,null,cs.vhbl_co_ix,ph.co_ix) as vhbl_co_ix,
	cs.cust_type,
	cs.dely_dt	
	from 	min.df_gnb_chas cs,
			min.vtr_gnb_v_purc_detl pd,
			min.vtr_gnb_v_sale_detl sd,
			min.df_gnb_vcust cu,
			min.tr_gnb_v_vhbl ph
	where cs.chas_ix = pd.chas_ix(+)
	  and cs.chas_ix = sd.chas_ix(+)
	  and sd.vcust_ix = cu.vcust_ix(+)
	  and pd.vhbl_ix = ph.vhbl_ix(+)
;
grant select on vdf_gnb_chas to min_user
;


//drop table df_gnb_jobtype
//;
create table df_gnb_jobtype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  jobtype_ix    number(18,0)	constraint df_gnb_jobtype_PK primary key,
  jobtype_cd    char(10)    	constraint df_gnb_jobtype_cd_upper_case 
                           	check( jobtype_cd = upper( jobtype_cd ) )
										constraint df_gnb_jobtype_U1 unique,
  jobtype_title varchar2(50),
  srv_yn char (1),
  notes			varchar2(250)
)	
;
grant all on df_gnb_jobtype to min_user
;

//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',511,'R','Repair');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',512,'W','Warranty');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',513,'P','PDI');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',514,'1','1st Free Srv');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',515,'2','2nd Free Srv');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',516,'3','3rd Free Srv');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',517,'4','4th Free Srv');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',518,'5','5th Free Srv');
//
//insert into min.df_gnb_jobtype
//(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
//values 
//('d_df_gnb_jobtype_1',519,'6','6th Free Srv');
//
//commit ;
//





//drop table df_gnb_custtype
//;
create table df_gnb_custtype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  custtype_ix    number(18,0)	constraint df_gnb_custtype_PK primary key,
  custtype_cd    char(50)    	check( custtype_cd =  custtype_cd  )
										constraint df_gnb_custtype_U1 unique,
  custtype_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_custtype to min_user
;

//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',505,'STU','STU');
//
//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',506,'Private','Private');
//
//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',507,'Project','Project');
//
//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',508,'MARSHALL CORPN. LTD','MARSHALL CORPN. LTD');
//
//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',509,'PSV1/30','PSV1/30');
//
//insert into min.df_gnb_custtype
//(min_mid,custtype_ix,custtype_cd,custtype_title) 
//values 
//('d_df_gnb_custtype_1',510,'SENBO ENGG. LTD','SENBO ENGG. LTD');
//
//commit ;





//drop table df_gnb_vehitype
//;
create table df_gnb_vehitype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  vehitype_ix    number(18,0)	constraint df_gnb_vehitype_PK primary key,
  vehitype_cd    char(10)    	constraint df_gnb_vehitype_cd_upper_case 
                           	check( vehitype_cd = upper( vehitype_cd ) )
										constraint df_gnb_vehitype_U1 unique,
  vehitype_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_vehitype to min_user
;

//insert into min.df_gnb_vehitype
//(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
//values 
//('d_df_gnb_vehitype_1',501,'MDV','MDV');
//
//insert into min.df_gnb_vehitype
//(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
//values 
//('d_df_gnb_vehitype_1',502,'LCV/ICV','LCV/ICV');
//
//insert into min.df_gnb_vehitype
//(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
//values 
//('d_df_gnb_vehitype_1',503,'HGP','HGP');
//
//insert into min.df_gnb_vehitype
//(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
//values 
//('d_df_gnb_vehitype_1',504,'JEEP','JEEP');
//
//commit ;

//alter table "df_gnb_chas" to add a column)

alter table df_gnb_chas add
(cust_ix number(18,0) 
		constraint df_gnb_chas_F4
		references df_gnb_cust( cust_ix ));


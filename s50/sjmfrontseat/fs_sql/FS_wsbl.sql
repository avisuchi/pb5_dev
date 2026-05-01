
////	Workshop Job Billing Transation table
//
//drop table min.di_gnb_w_wsbl_type
//;
//drop table min.tr_gnb_w_fsc_detl
//;
//drop table min.tr_gnb_w_fsc
//;
//drop table min.tr_gnb_w_wsbl_claim
//;
//drop table min.tr_gnb_w_wsbl_itdetl
//;
//drop table min.tr_gnb_w_wsbl_lbdetl
//;
//drop table min.tr_gnb_w_wsbl
//;
//drop table min.tr_gnb_w_sublet_detl
//;
//drop table min.tr_gnb_w_sublet
//;

create table min.tr_gnb_w_sublet
( min_uid		varchar(50)  default current user,
  min_udt		date	default current date,
  min_mid		varchar(50),
  min_stat		varchar(50),
  sublet_ix		numeric(18,0)  primary key,
  co_ix			numeric(18,0) 	
									  	references min.df_co( co_ix ),  
  ref_no			varchar(15),
  bl_pass_dt	date,
  wo_dt			date,
  cont_ix		numeric(18,0) 	
  										references min.df_gnb_cont( cont_ix ),
  cont_chal_no	varchar(25),
  cont_chal_dt	date,
  cont_bl_no	varchar(25),
  cont_bl_dt	date,
  cash_cont_name	varchar(50),
  cash_cont_add	varchar(200),
  pb_ix			numeric(18,0)  
										references min.df_pb( pb_ix ),
  ac_ix_purc	numeric(18,0)  
               					references min.df_ac( ac_ix ),
  fa_ix			numeric(18,0)  
               					references min.tr_fa( fa_ix ),
  labr_chg		numeric(14,2),  
  adj_desc1		varchar(50),
  adj_amt1	   numeric(14,2),
  bill_value	numeric(14,2),
  narration		varchar(2000),
  notes			varchar(500),
  wo_no			varchar(25)
)
;
grant all on min.tr_gnb_w_sublet to min_user
;

create table min.tr_gnb_w_sublet_detl
( sublet_ix	numeric(18,0) not null 	
												references min.tr_gnb_w_sublet( sublet_ix ),  
  sublet_detl_ix	numeric(18,0)  primary key,
  slno		numeric(18,0), 
  labr_ix	numeric(18,0) 	
									references min.df_gnb_labr( labr_ix ),
  qnty		numeric(18,4),
  rt			numeric(14,2),
  amt			numeric(14,2),
  cost_amt	numeric(14,2),
  rjob_ix	numeric(18,0)  
									references min.df_gnb_rjob( rjob_ix )
)
;
grant all on min.tr_gnb_w_sublet_detl to min_user
;
//create index tr_w_sublet_sublet_ix on min.tr_gnb_w_sublet_detl( sublet_ix )
//;

create table min.tr_gnb_w_wsbl
( min_uid     varchar(50)        default current user,
  min_udt     date        default current date  ,
  min_mid     varchar(50),
  min_stat    varchar(50),
  wsbl_ix     numeric(18,0)  	primary key,
  co_ix       numeric(18,0)  	
                            	references min.df_co( co_ix ),
  wsbl_type	  varchar(10), 
  wsbl_no     varchar(15),
  wsbl_dt	  date,
  rjob_ix	  numeric(18,0)  	
				  						references min.df_gnb_rjob( rjob_ix ),
  pb_ix		  numeric(18,0)   
				  						references min.df_pb( pb_ix ),
  fa_ix       numeric(18,0)  	
              						references min.tr_fa( fa_ix ),
  adj_id				numeric(18),				
  challan_no      varchar(50),
  challan_dt      date,
  gate_pass_no    varchar(50),
  gate_pass_dt 	date,
  tot_labour		numeric(12,2),
  tot_sublet		numeric(12,2),
  tot_spares		numeric(12,2),
  tot_lubricants	numeric(12,2),
  tot_consumables numeric(12,2),
  disc_perc			numeric(6,2),
  disc_amt			numeric(12,2),
  hnd_perc    		numeric(6,2),
  hnd_amt    		numeric(12,2),
  stax_ix       	numeric(18,0) 	
                  					references min.df_gnb_stax( stax_ix ),
  stax_perc			numeric(6,2),
  stax_amt			numeric(12,2),
  surc_perc			numeric(6,2),
  surc_amt			numeric(12,2),
  ro_amt				numeric(3,2),
  bill_value	  	numeric(12,2),
  narration     	varchar(50),
  notes         	varchar(500),
  labour_disc_amt	numeric(12,2),
  sublet_disc_amt	numeric(12,2),
  spares_disc_amt	numeric(12,2),
  cust_title 		varchar(50),
  address    		varchar(200),  
  cust_ix       	numeric(18,0) 	
                  					references min.df_gnb_cust( cust_ix ),
  estm_no			varchar(25),
  estm_dt			date,
  hnd_method 		char(1),
  freight_amt		numeric(12,2),
  excise_perc		numeric(6,2),
  excise_amt		numeric(12,2),
  srvtax_perc		numeric(6,2),
  srvtax_amt		numeric(12,2),
  bill_dtm 			datetime,
  tot_yn				varchar(10),
  tot_perc 			numeric(10,2),
  t_o_t_amt 		numeric(10,2),
  rjob_type 		varchar(15)
)
;
create index tr_w_wsbl_fa_ix on min.tr_gnb_w_wsbl ( fa_ix )
//	required by Outstanding Statement
;
create index tr_w_wsbl_rjob_ix on min.tr_gnb_w_wsbl(rjob_ix)
;
grant all on min.tr_gnb_w_wsbl to min_user
;

create table min.tr_gnb_w_wsbl_lbdetl
( wsbl_ix	numeric(18,0) not null 	
												references min.tr_gnb_w_wsbl( wsbl_ix ),  
  wsbl_lbdetl_ix	numeric(18,0) 		primary key,
  type		numeric(1,0), // 1=Labour, 2=Sublet
  slno		numeric(18,0), 
  sublet_detl_ix	numeric(18,0) 		
												references min.tr_gnb_w_sublet_detl( sublet_detl_ix ),  
  labr_ix	numeric(18,0) 	
									references min.df_gnb_labr( labr_ix ),
  qnty		numeric(18,4),
  orig_rt	numeric(14,2),
  adj_perc  numeric(6,2),  
  net_rt		numeric(14,2),
  net_amt	numeric(14,2),
  sales_amt	numeric(14,2),
  rjob_labr_ix numeric(18,0) 	references 	min.tr_gnb_rjob_labr(rjob_labr_ix),
  notes 		varchar(50)  
)
;
grant all on min.tr_gnb_w_wsbl_lbdetl to min_user
;
//create index tr_w_wsbl_lbdetl_wsbl_ix on min.tr_gnb_w_wsbl_lbdetl( wsbl_ix )
//; 
//create index tr_w_wsbl_lbdetl_sublet_detl_ix on min.tr_gnb_w_wsbl_lbdetl( sublet_detl_ix )
//; 

create table min.tr_gnb_w_wsbl_itdetl
( wsbl_ix	numeric(18,0) 	not null 
									references min.tr_gnb_w_wsbl( wsbl_ix ),  
  wsbl_itdetl_ix	numeric(18,0)  primary key,
  type		numeric(1,0), // 1=Spares, 2=Lubricants, 3=Consumables
  slno		numeric(18,0), 
  spbl_detl_ix	numeric(18,0) 	
										references min.tr_gnb_spchbl_detl( spbl_detl_ix ),  
  lpur_detl_ix	numeric(18,0) 	
										references min.tr_gnb_sppu_lpur_detl( lpur_detl_ix ),  
  item_ix	numeric(18,0) 		
										references min.df_item( item_ix ),
  qnty		numeric(18,4),
  orig_rt	numeric(14,2),
  adj_perc	numeric(6,2),
  net_rt		numeric(14,2),
  net_amt	numeric(14,2),
  sales_amt	numeric(14,2),  
  excise_rate	numeric(6,2),
  notes 		varchar(50)
)
;
grant all on min.tr_gnb_w_wsbl_itdetl to min_user
;
//create index tr_gnb_w_wsbl_itdetl_I1 on min.tr_gnb_w_wsbl_itdetl( wsbl_ix )
//; 
//create index tr_gnb_w_wsbl_itdetl_I2 on min.tr_gnb_w_wsbl_itdetl( lpur_detl_ix )
//; 
//create index tr_gnb_w_wsbl_itdetl_I3 on min.tr_gnb_w_wsbl_itdetl( spbl_detl_ix )
//; 


create table min.tr_gnb_w_wsbl_claim
( 	wsbl_ix						numeric(18,0) not null 	
																	references min.tr_gnb_w_wsbl( wsbl_ix ),  
  	wsbl_claim_ix				numeric(18,0)  primary key,
	slno							numeric(2,0),
	stu_pem_cd					varchar(10),
	within_warr_yn				char(1),
	pdi_done						char(1),
	fs1_done						char(1),
	fs2_done						char(1),
	fs3_done						char(1),
	cust_type					varchar(4),
	veh_appl						varchar(4),
	oper_cond					varchar(4),
	load_carrd					varchar(20),
	presale_warr_yn			char(1),
	cust_parts_yn				char(1),
	cust_settl_type			varchar(20),
	dealer_rpt					varchar(1000),
	parts_sent_to				varchar(100),
	gc_ref_no					varchar(25),
	gc_ref_dt					date,
	transporter					varchar(50)
)
;
grant all on min.tr_gnb_w_wsbl_claim to min_user
;
//create index tr_gnb_w_wsbl_claim_I1 on min.tr_gnb_w_wsbl_claim( wsbl_ix )
//; 

create table min.tr_gnb_w_fsc
( min_uid	varchar(50) default current user,
  min_udt	date	default current date,
  min_mid	varchar(50),
  min_stat	varchar(50),
  fsc_ix		numeric(18,0)  primary key,
  co_ix		numeric(18,0) 	
									references min.df_co( co_ix ),  
  ref_no		varchar(15),
  doc_dt		date,
  pb_ix		numeric(18,0)  	
										references min.df_pb( pb_ix ),
  ac_ix_sale	numeric(18,0)  
               					references min.df_ac( ac_ix ),
  fa_ix			numeric(18,0)  
               					references min.tr_fa( fa_ix ),
  cust_ix		numeric(18,0) 	
										references min.df_gnb_cust( cust_ix ),
  narration		varchar(2000),
  notes			varchar(500),
  doc_value			numeric(14,2),
  labour_amt		numeric(14,2),
  spares_amt		numeric(14,2),
  lubricants_amt	numeric(14,2),
  mf_ix 			numeric(18,0) 	
										references min.df_gnb_mf(mf_ix)
)
;
grant all on min.tr_gnb_w_fsc to min_user
;

create table min.tr_gnb_w_fsc_detl
( fsc_ix			numeric(18,0) not null 	
													references min.tr_gnb_w_fsc( fsc_ix ),  
  fsc_detl_ix	numeric(18,0)  primary key,
  slno			numeric(18,0), 
  wsbl_ix		numeric(18,0) 	
										references min.tr_gnb_w_wsbl( wsbl_ix ),
  fsc_no			varchar(15),
  fsc_dt			date
)
;
grant all on min.tr_gnb_w_fsc_detl to min_user
;
//create index tr_gnb_w_fsc_detl_I1 on min.tr_gnb_w_fsc_detl( fsc_ix )
//; 
//create index tr_gnb_w_fsc_detl_I2 on min.tr_gnb_w_fsc_detl( wsbl_ix )
//; 


create table min.di_gnb_w_wsbl_type
( slno			numeric(2),
  cd				varchar(10)  primary key,
  title			varchar(50),
  bill			numeric(1),
  claim			numeric(1),
  fa_post		numeric(1),
  stax			numeric(1),
  claim_type	char(1),		
  labr_claim	numeric(1),
  parts_claim	numeric(1),
  fsc				numeric(1),
  labour			numeric(1),	
  sublet			numeric(1),	
  spares			numeric(1),	
  lubricants	numeric(1),	
  consumables	numeric(1),
  print_dw     varchar(50)
)
;
grant all on min.di_gnb_w_wsbl_type to min_user
;

insert into min.di_gnb_w_wsbl_type values
(00,'SPW',	'Bill:Spare Parts',						1,0,1,1,'' ,0,0,0, 0,0,1,0,0, 'd_prn_wsbl_spw');
insert into min.di_gnb_w_wsbl_type values
(01,'WKS',	'Bill:Workshop Labour',					1,0,1,0,'' ,0,0,0, 1,1,0,1,1, 'd_prn_wsbl_wks');
insert into min.di_gnb_w_wsbl_type values
(02,'DN',	'Debit Note (AL)',						1,0,1,0,'' ,0,0,0, 1,1,1,1,1, 'd_prn_wsbl_dn');
insert into min.di_gnb_w_wsbl_type values
(03,'DN-MM','Debit Note (MM)',						1,0,1,0,'' ,0,0,0, 1,1,1,1,1, 'd_prn_wsbl_dn');
insert into min.di_gnb_w_wsbl_type values
(10,'CLM-O','Claim: Regular',							0,1,1,0,'O',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(11,'CLM-O-R','Claim: Regular (Refundable)',		0,1,1,0,'O',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(12,'CLM-C','Claim: Ancilliary',						0,1,1,0,'C',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(13,'CLM-C-R','Claim: Ancilliary (Refundable)',	0,1,1,0,'C',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(14,'CLM-L','Claim: Labour',							0,1,1,0,'L',1,0,0, 1,0,0,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(15,'CLM-N','Claim: Modification',					0,1,1,0,'N',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(16,'CLM-K','Claim: Campaign',						0,1,1,0,'K',0,1,0, 1,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(17,'CLM-B','Claim: Campaign without Labour',	0,1,1,0,'B',0,1,0, 0,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(18,'CLM-S','Claim: Spare Parts',					0,1,1,0,'S',0,1,0, 0,0,1,0,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(19,'FSC','Claim: Free Service',						0,1,0,0,'+',0,1,1, 1,0,1,1,0, 'd_warr_claim_form_print');
insert into min.di_gnb_w_wsbl_type values
(20,'CLM-MM','Claim: Mahindra (Genl)',				0,1,1,0,'G',1,1,0, 1,1,1,0,0, 'd_warr_claim_form_print');
insert into min.min.di_gnb_w_wsbl_type values
(90,'P-SPW','Proforma-Spare Parts',					1,0,0,0,'' ,0,0,0, 0,0,1,1,1, 'd_prn_wsbl_spw');
insert into min.di_gnb_w_wsbl_type values
(91,'P-WKS','Proforma-Labour',						1,0,0,0,'' ,0,0,0, 1,1,0,0,0, 'd_prn_wsbl_wks');
commit ;
 	
//drop view min.vdf_rjob_type
//;    
// this view vdf_rjob_type is out of use 
// in case any references still exist they should be modified
//create view min.vdf_rjob_type as  
// SELECT 'R' job_id,   
//         rpad('Repair',30)job_type
//    FROM min.df_co   
//	union
//  SELECT 'W' job_id,   
//         rpad('Warranty',30)job_type
//    FROM min.df_co   
//	union
//  SELECT 'P' job_id,   
//         rpad('PDI',30)job_type  
//    FROM min.df_co   
//	union
//  SELECT '1' job_id,   
//         rpad('First Free Service',30)job_type  
//    FROM min.df_co   
//	union
//  SELECT '2' job_id,   
//         rpad('Second Free Service',30)job_type  
//    FROM min.df_co   
//   union 
//  SELECT '3' job_id,   
//         rpad('Third Free Service',30)job_type  
//   FROM min.df_co   
//  union   
//  SELECT '4' job_id,   
//         rpad('Fourth Free Service',30)job_type  
//   FROM min.df_co   
//  union
//  SELECT '5' job_id,   
//         rpad('Fifth Free Service',30)job_type  
//   FROM min.df_co   
//   union
//  SELECT '6' job_id,   
//         rpad('Sixth Free Service',30)job_type  
//   FROM min.df_co   
//;
//grant select on vdf_rjob_type to min_user 
//;
//
//drop view min.vdf_gnb_chas
//;
//create view min.vdf_gnb_chas as
//select
//	cs.chas_ix, 
//	cs.chas_no, 
//	cs.model_ix, 
//	cs.eng_no,
//  	decode(sd.vhbl_ix,null,cs.cust_title,cu.vcust_title) as cust_title,
//  	decode(sd.vhbl_ix,null,cs.address,cu.address) as address,
//	cs.reg_no,
//	cs.reg_dt,
//	pd.vhbl_ix,
//	sd.vhbl_ix as sale_vhbl_ix,
//	decode(pd.vhbl_ix,null,cs.inv_no,pd.vhbl_no) as inv_no,
//	decode(pd.vhbl_ix,null,cs.inv_dt,pd.vhbl_dt) as inv_dt,
//	cs.dealer,
//	cs.dealer_cd,
//	decode(pd.vhbl_ix,null,cs.vhbl_co_ix,ph.co_ix) as vhbl_co_ix,
//	cs.cust_type,
//	cs.dely_dt	
//	from 	min.df_gnb_chas cs,
//			min.vtr_gnb_v_purc_detl pd,
//			min.vtr_gnb_v_sale_detl sd,
//			min.df_gnb_vcust cu,
//			min.tr_gnb_v_vhbl ph
//	where cs.chas_ix = pd.chas_ix(+)
//	  and cs.chas_ix = sd.chas_ix(+)
//	  and sd.vcust_ix = cu.vcust_ix(+)
//	  and pd.vhbl_ix = ph.vhbl_ix(+)
//;
//grant select on min.vdf_gnb_chas to min_user
//;
//








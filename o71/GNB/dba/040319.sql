alter table tr_gnb_w_wsbl_claim
add
(	fault_cd				varchar2(20),
	unit_slno			varchar2(50),
	supp_complain_cd	varchar2(10),
	kms_per_day			numeric(7,2),
	aggr_spec			varchar2(2000)
) ;

alter table df_gnb_labr_req_item 
add
(model_ix number(18,0) 
		constraint modl_labr_req_F3
		references df_gnb_model( model_ix ));

//Account Posting of similar customer for different branches

create table df_gnb_cust_account
( min_uid    			number        default UID,
  min_udt    			date          DEFAULT sysdate,
  min_mid    			varchar2(50),
  min_stat   			varchar2(50),
  cust_account_ix    number(18,0)  constraint df_gnb_cust_account_PK primary key,
  co_ix					number(18,0) constraint df_gnb_cust_account_F1 
							references df_co( co_ix ),  
  cust_ix				number(18,0) constraint df_gnb_cust_account_F2 
							references df_gnb_cust( cust_ix ),  
  ac_ix					number(18,0) constraint df_gnb_cust_account_F3 
							references df_ac( ac_ix )  
)
;
grant all on df_gnb_cust_account to min_user
;


alter table min.df_gnb_rjob add(est_yn char(1));
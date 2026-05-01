drop table	min.tr_sale_detl
;
drop table	min.tr_sale
;
drop table	min.tr_purch_detl
;
drop table	min.tr_purch
;
drop table	min.tr_remit_detl
;
drop table	min.tr_remit
;
drop table	min.tr_surdr_detl
;
drop table	min.tr_surdr
;

create table	min.tr_sale	
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	sale_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	sale_type			varchar(20)												,
	docno					varchar(20)												,
	docdt					date														,
	agent_ix				numeric(18,0)											,
	cust_ix				numeric(18,0)											,
	spons_org			varchar(100)											,
	cust_name			varchar(50)												,
	cust_address		varchar(200)											,
	cust_nationality	varchar(50)												,
	cust_destination	varchar(100)											,
	cust_tkt_no			varchar(50)												,
	cust_journey_dt	date														,
	cust_stay_prd		varchar(20)												,
	pass_no				varchar(20)												,
	pass_issu_dt		date														,
	pass_issu_place	varchar(50)												,
	pass_valid_upto	date														,
	tot_examt_value	numeric(15,2)											,
	ag_tot_comm_amt	numeric(15,2)											,
	tot_amt				numeric(15,2)											,
	cust_tot_comm_amt	numeric(15,2)											,
	chq_details			varchar(200)											,
	sale_exe_ix			numeric(18,0)											,
	notes            	varchar(500)                  					,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	adj_ix				numeric(18,0)											,
	primary key	(sale_ix)		
);


create table min.tr_sale_detl	
(	
	sale_detl_ix		numeric(18,0)	not null								,
	sale_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	quota					varchar(5)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	rt_basis				varchar(10)												,
	ag_comm_rt			numeric(7,2)											,
	ag_comm_amt			numeric(15,2)											,
	cust_comm_rt		numeric(7,2)											,
	cust_comm_amt		numeric(15,2)											,
	examt					numeric(15,2)											,
	exrate_sale			numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(sale_detl_ix)				
);


create table min.tr_remit	
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	remit_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	banker_ix			numeric(18,0)											,
	tot_examt_value	numeric(15,2)											,
	othr_amt				numeric(10,2)											,
	tot_amt				numeric(15,2)											,
	chq_detials			varchar(200)											,				
	notes            	varchar(500)                  					,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	adj_ix				numeric(18,0)											,
	primary key	(remit_ix)	
);


create table min.tr_remit_detl	
( 	
	remit_detl_ix		numeric(18,0)	not null								,
	remit_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	sale_detl_ix		numeric(18,0)											,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_remit		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(remit_detl_ix)	
);


create table	min.tr_purch
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	purch_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	purch_type			varchar(20)												,
	docno					varchar(20)												,
	docdt					date														,
	agent_ix				numeric(18,0)											,
	cust_ix				numeric(18,0)											,
	cust_name			varchar(50)												,
	cust_address		varchar(200)											,
	cust_nationality	varchar(50)												,
	pass_no				varchar(20)												,
	pass_issu_dt		date														,
	pass_issu_place	varchar(50)												,
	pass_valid_upto	date														,
	ag_tot_comm_amt	numeric(15,2)											,
	cust_tot_comm_amt	numeric(15,2)											,
	tot_examt_value	numeric(15,2)											,
	tot_amt				numeric(15,2)											,
	notes            	varchar(500)                  					,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	adj_ix				numeric(18,0)											,
	chq_details			varchar(200)											,
	primary key	(purch_ix)		
);


create table min.tr_purch_detl	
(	
	purch_detl_ix		numeric(18,0)	not null								,
	purch_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	rt_basis				varchar(10)												,
	ag_comm_rt			numeric(7,2)											,
	ag_comm_amt			numeric(15,2)											,
	cust_comm_rt		numeric(7,2)											,
	cust_comm_amt		numeric(15,2)											,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_purch		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(purch_detl_ix)				
);



create table min.tr_surdr	
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	surdr_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	dealer_ix			numeric(18,0)											,
	tot_examt_value	numeric(15,2)											,
	othr_amt				numeric(10,2)											,
	tot_amt				numeric(15,2)											,
	chq_detials			varchar(200)											,				
	notes            	varchar(500)                  					,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	adj_ix				numeric(18,0)											,
	primary key	(surdr_ix)	
);


create table min.tr_surdr_detl	
( 	
	surdr_detl_ix		numeric(18,0)	not null								,
	surdr_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	purch_detl_ix		numeric(18,0)											,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_surdr		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(surdr_detl_ix)	
);

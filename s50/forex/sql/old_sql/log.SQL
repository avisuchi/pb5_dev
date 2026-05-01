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

CREATE TABLE min.tr_purch
(	min_uid 					varchar(50) NOT NULL,
   min_mid 					varchar(50) ,
   min_stat 				varchar(50) ,
   purch_ix 				numeric(22,0) NOT NULL,
   co_ix		 				numeric(22,0) ,
   purch_type 				varchar(20) ,
   docno 					varchar(20) NOT NULL,
   docdt		 				date ,
   agent_ix 				numeric(22,0) ,
   cust_ix 					numeric(22,0) ,
   cust_name 				varchar(50) ,
   cust_address 			varchar(200) ,
   cust_nationality 		varchar(50) ,
   pass_no 					varchar(20) ,
   pass_issu_dt 			date ,
   pass_issu_place 		varchar(50) ,
   pass_valid_upto 		date ,
   ag_tot_comm_amt 		numeric(19,2) ,
   cust_tot_comm_amt 	numeric(19,2) ,
   tot_examt_value 		numeric(19,2) ,
   tot_amt 					numeric(19,2) ,
   notes 					varchar(500) ,
   fa_ix 					numeric(22,0) ,
   pb_ix 					numeric(22,0) ,
   adj_ix 					numeric(22,0) ,
   chq_details 			varchar(200) ,
   docno_p 					varchar(20) ,
   docno_e 					varchar(20) ,
   chq_no 					varchar(20) ,
   acyear_ix 				numeric(20,0) NOT NULL
);
 
CREATE UNIQUE INDEX tr_purch unique (docno,acyear_ix) ON min.tr_purch (docno , acyear_ix )
;




CREATE TABLE min.tr_purch_detl
        (purch_detl_ix numeric(20,0) NOT NULL,
       purch_ix numeric(20,0) NOT NULL,
       slno numeric(7,0) NOT NULL,
       currency_ix numeric(20,0) ,
       tc_cn varchar(3) ,
       tc_preffix varchar(10) ,
       tc_fr_no varchar(20) ,
       tc_to_no varchar(20) ,
       rt_basis varchar(10) ,
       ag_comm_rt numeric(9,2) ,
       ag_comm_amt numeric(17,2) ,
       cust_comm_rt numeric(9,2) ,
       cust_comm_amt numeric(17,2) ,
       tc_denomination numeric(9,2) ,
       tc_qnty numeric(9,2) ,
       examt numeric(17,2) ,
       exrate_purch numeric(10,3) ,
       examt_value numeric(17,2) );

CREATE TABLE min.tr_sale
        (min_uid varchar(50) NOT NULL,
       min_mid varchar(50) ,
       min_stat varchar(50) ,
       sale_ix numeric(20,0) NOT NULL,
       co_ix numeric(20,0) ,
       sale_type varchar(20) ,
       docno varchar(20) NOT NULL,
       docdt date ,
       agent_ix numeric(20,0) ,
       cust_ix numeric(20,0) ,
       cust_name varchar(50) ,
       cust_address varchar(200) ,
       cust_nationality varchar(50) ,
       cust_destination varchar(100) ,
       cust_tkt_no varchar(50) ,
       cust_journey_dt date ,
       cust_stay_prd varchar(20) ,
       docno_b varchar(20) ,
       pass_no varchar(20) ,
       pass_issu_dt date ,
       pass_issu_place varchar(50) ,
       pass_valid_upto date ,
       tot_examt_value numeric(17,2) ,
       ag_tot_comm_amt numeric(17,2) ,
       tot_amt numeric(17,2) ,
       cust_tot_comm_amt numeric(17,2) ,
       chq_details varchar(200) ,
       sale_exe_ix numeric(20,0) ,
       notes varchar(500) ,
       fa_ix numeric(20,0) ,
       pb_ix numeric(20,0) ,
       adj_ix numeric(20,0) ,
       spons_org varchar(100) ,
       acyear_ix numeric(20,0) NOT NULL,
       docno_g varchar(20) ,
       chq_no varchar(20) );
 
CREATE UNIQUE INDEX tr_sale unique (docno,acyear_ix)
        ON min.tr_sale
        (docno ,
       acyear_ix );
 


CREATE TABLE min.tr_sale_detl
        (sale_detl_ix numeric(20,0) NOT NULL,
       sale_ix numeric(20,0) NOT NULL,
       slno numeric(7,0) NOT NULL,
       currency_ix numeric(20,0) ,
       tc_cn varchar(3) ,
       quota varchar(5) ,
       tc_preffix varchar(10) ,
       tc_fr_no varchar(20) ,
       tc_to_no varchar(20) ,
       tc_denomination numeric(9,2) ,
       tc_qnty numeric(9,2) ,
       rt_basis varchar(10) ,
       ag_comm_rt numeric(9,2) ,
       ag_comm_amt numeric(17,2) ,
       cust_comm_rt numeric(9,2) ,
       cust_comm_amt numeric(17,2) ,
       examt numeric(17,2) ,
       exrate_sale numeric(10,3) ,
       examt_value numeric(17,2) );
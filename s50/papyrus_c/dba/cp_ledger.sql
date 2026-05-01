
//A/c Transfer

drop table "min"."xf_fat_vch_dt" ;
drop table "min"."xf_fat_vch_hdr" ;

create table "min"."xf_fat_vch_hdr"(
a_txnid 			 	integer  		NOT NULL ,              //	Transaction Identification Number
tc_code			 	varchar (2) NOT NULL ,              //	TC No
a_vocno 			 	varchar (5) NOT NULL ,              //	Vourcher No.
a_vocdt 			 	datetime NOT NULL ,              //	Voucher Date
a_gvocno 		 	varchar (5)  ,              //	Dummy Field
a_duedt 				datetime ,              //	Dummy Field
a_refno 				varchar (10)  ,              //	Dummy Field
a_refdt 				datetime  ,              //	Dummy Field
a_narration 		varchar (200) ,              //	Narration
year_id 				tinyint NOT NULL,              //	Accounting year
a_foxpro 			bit NOT NULL ,              //	Dummy Field
last_user_modified varchar (5)  ,              //	Last user name
last_date_modified datetime ,              //	Last userr date
payee 				varchar (5) ,              //	Dummy Field
payee_name 			varchar (50) ,              //	Payee
drawee_bank 		varchar (25) ,              //	Drawn Bank
place 				varchar (40) ,              //	Drawn Place
is_int_recd 		integer ,              //	Dummy Field
cheque_no 			varchar (20)  ,              //	Cheque No.
cheque_date 		datetime,              //	Cheque Date.
status_no 			tinyint ,              //	Dummy Field
clear_date 			datetime  ,              //	Reliazation Date
cleared 				bit NOT NULL ,              //	True if relized
cheque_returned 	bit NOT NULL 			//Dummy Field
);

grant all on "min"."xf_fat_vch_hdr" to min_user;

create table "min"."xf_fat_vch_dt" (	
a_txnid 				integer 		NOT NULL ,              //	Transaction Identification Number
a_slno 				integer 			NOT NULL ,              //	Voucher Sl.no
a_amount 			numeric(12, 2) NOT NULL ,              //	Credit /Debit Amount
a_debit 				bit NOT NULL ,              //	Credit /Debit Flage (0/1)
a_code 				varchar (4) NOT NULL ,              //	Main Account Code
asl_code 			varchar (5)  ,              //	Sub Code
cst_code 			varchar (3) ,              //	Cost Code
anl_code 			varchar (1)  ,              //	Analysis code
cross_main 			varchar (4)  ,              //	Dummy Field
cross_sub 			varchar (5)  ,              //	Dummy Field
remarks 				varchar (50) ,              //	Ledger Narration 
ledger_type 		tinyint NOT NULL ,              //	Dummy Field
ref_txnid			integer	NOT NULL ,              //	Dummy Field
reference_no 		varchar (20) ,              //	Reference No
reference_date 	datetime ,              //	Reference Date
row_type 			tinyint NOT NULL 				//	Dummy Field
);

grant all on "min"."xf_fat_vch_dt" to min_user;

//collection transfer
//same as fa

drop table "min"."xf_mkt_collect_dtl" ;
drop table "min"."xf_mkt_collect_hdr" ;

create table "min"."xf_mkt_collect_hdr"(
a_txnid 			 	integer  		NOT NULL ,              //	Transaction Identification Number
tc_code			 	varchar (2) NOT NULL ,              //	TC No
a_vocno 			 	varchar (5) NOT NULL ,              //	Vourcher No.
a_vocdt 			 	datetime NOT NULL ,              //	Voucher Date
a_gvocno 		 	varchar (5)  ,              //	Dummy Field
a_duedt 				datetime ,              //	Dummy Field
a_refno 				varchar (10)  ,              //	Dummy Field
a_refdt 				datetime  ,              //	Dummy Field
a_narration 		varchar (200) ,              //	Narration
year_id 				tinyint NOT NULL,              //	Accounting year
a_foxpro 			bit NOT NULL ,              //	Dummy Field
last_user_modified varchar (5)  ,              //	Last user name
last_date_modified datetime ,              //	Last userr date
payee 				varchar (5) ,              //	Dummy Field
payee_name 			varchar (50) ,              //	Payee
drawee_bank 		varchar (25) ,              //	Drawn Bank
place 				varchar (40) ,              //	Drawn Place
is_int_recd 		integer ,              //	Dummy Field
cheque_no 			varchar (20)  ,              //	Cheque No.
cheque_date 		datetime,              //	Cheque Date.
status_no 			tinyint ,              //	Dummy Field
clear_date 			datetime  ,              //	Reliazation Date
cleared 				bit NOT NULL ,              //	True if relized
cheque_returned 	bit NOT NULL 			//Dummy Field
);

grant all on "min"."xf_mkt_collect_hdr" to min_user;

create table "min"."xf_mkt_collect_dtl" (	
a_txnid 				integer 		NOT NULL ,              //	Transaction Identification Number
a_slno 				integer 			NOT NULL ,              //	Voucher Sl.no
a_amount 			numeric(12, 2) NOT NULL ,              //	Credit /Debit Amount
a_debit 				bit NOT NULL ,              //	Credit /Debit Flage (0/1)
a_code 				varchar (4) NOT NULL ,              //	Main Account Code
asl_code 			varchar (5)  ,              //	Sub Code
cst_code 			varchar (3) ,              //	Cost Code
anl_code 			varchar (1)  ,              //	Analysis code
cross_main 			varchar (4)  ,              //	Dummy Field
cross_sub 			varchar (5)  ,              //	Dummy Field
remarks 				varchar (50) ,              //	Ledger Narration 
ledger_type 		tinyint NOT NULL ,              //	Dummy Field
ref_txnid			integer	NOT NULL ,              //	Dummy Field
reference_no 		varchar (20) ,              //	Reference No
reference_date 	datetime ,              //	Reference Date
row_type 			tinyint NOT NULL 				//	Dummy Field
);

grant all on "min"."xf_mkt_collect_dtl" to min_user;
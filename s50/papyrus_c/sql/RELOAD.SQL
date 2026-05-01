drop table "min"."tr_intt_2";
drop table "min"."tr_rcpt_drnt_chq_detl";
drop table "min"."tr_rcpt_drnt_detl";
drop table "min"."tr_rcpt_drnt";
drop table "min"."tr_drnt_2";
drop table "min"."df_permit_detl";
drop table "min"."df_permit";
drop table "min"."tr_stform_detl";
drop table "min"."tr_stform";
drop table "min"."tr_fa_detl_z";
drop table "min"."tr_fa_z";
drop table "min"."tr_rbt_crnt";
drop table "min"."tr_indent_detl";
drop table "min"."tr_indent";
drop table "min"."tr_cst_bill_detl";
drop table "min"."tr_intt";
drop table "min"."tr_cst_bill";
drop table "min"."tr_rcpt_st_chq_detl";
drop table "min"."tr_rcpt_st_detl";
drop table "min"."tr_rcpt_st";
drop table "min"."tr_rcpt_cst_chq_detl";
drop table "min"."tr_rcpt_cst_detl";
drop table "min"."tr_rcpt_cst";
drop table "min"."tr_opbl";
drop table "min"."tr_drnt";
drop table "min"."tr_crnt";
drop table "min"."tr_cst_oftk";
drop table "min"."tr_inchal_st";
drop table "min"."tr_inv_item";
drop table "min"."tr_inv";
drop table "min"."tr_dely_item";
drop table "min"."tr_dely";
drop table "min"."tr_inchal_item_st";
drop table "min"."tr_fa_detl";
drop table "min"."tr_fa";


CREATE TABLE "min"."tr_fa"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"fa_ix" 			numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"ref_no"        		varchar(15) NOT NULL,
	"fa_date"       		date NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("fa_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_fa" TO "min_user"
;
CREATE TABLE "min"."tr_fa_detl"
(
	"fa_ix" 			numeric(18,0) NOT NULL,
	"fa_detl_ix"    		numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"drcr"  			char(1) NOT NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"cq_no" 			varchar(20) NULL,
	"cq_clg_dt"     		date NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	"party_ix"      		numeric(18,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_fa_detl" TO "min_user"
;
CREATE TABLE "min"."tr_inchal_item_st"
(
	"inchal_detl_ix"        	numeric(18,0) NOT NULL,
	"inchal_ix"     		numeric(18,0) NOT NULL,
	"inchal_slno"   		numeric(5,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"lotno" 			varchar(15) NULL,
	"no_of_bales"   		numeric(10,2) NULL,
	"no_of_reams"   		numeric(10,2) NULL,
	"qlty_qnty"     		numeric(12,2) NULL,
	"co_no" 			varchar(50) NULL,
	"indent_detl_ix"        	numeric(18,0) NULL,
	PRIMARY KEY ("inchal_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_inchal_item_st" TO "min_user"
;
CREATE TABLE "min"."tr_dely"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(15) NULL,
	"min_stat"      		varchar(15) NULL,
	"dely_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"dely_no"       		varchar(15) NOT NULL,
	"dely_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"dely_tot_wt"   		numeric(13,3) NOT NULL,
	"narration"     		varchar(250) NULL,
	PRIMARY KEY ("dely_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_dely" TO "min_user"
;
CREATE TABLE "min"."tr_dely_item"
(
	"dely_detl_ix"  		numeric(18,0) NOT NULL,
	"dely_ix"       		numeric(18,0) NOT NULL,
	"item_slno"     		numeric(5,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"inchal_detl_ix"        	numeric(18,0) NULL,
	"dely_item_no_of_bales" 	numeric(10,2) NULL,
	"dely_item_no_of_reams" 	numeric(10,2) NULL,
	"dely_item_qnty"        	numeric(12,2) NULL,
	"indent_detl_ix"        	numeric(18,0) NULL,
	PRIMARY KEY ("dely_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_dely_item" TO "min_user"
;
CREATE TABLE "min"."tr_inv"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(15) NULL,
	"min_stat"      		varchar(15) NULL,
	"inv_ix"        		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"inv_no"        		varchar(25) NOT NULL,
	"inv_dt"        		date NOT NULL,
	"dely_ix"       		numeric(18,0) NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"inv_due_dt"    		date NULL,
	"oct_rate"      		numeric(10,2) NULL,
	"oct_amt"       		numeric(10,2) NULL,
	"inv_inc_rate"  		numeric(10,2) NULL,
	"inv_inc_amt"   		numeric(10,2) NULL,
	"inv_cd_rate"   		numeric(10,2) NULL,
	"inv_cd_amt"    		numeric(10,2) NULL,
	"st_ix" 			numeric(18,0) NULL,
	"inv_st_rate"   		numeric(10,2) NULL,
	"inv_st_amt"    		numeric(10,2) NULL,
	"inv_cst_rate"  		numeric(10,2) NULL,
	"inv_cst_amt"   		numeric(10,2) NULL,
	"inv_ro_amt"    		numeric(10,2) NULL,
	"inv_nett_amt"  		numeric(15,2) NULL,
	"aradj_type"    		varchar(10) NULL,
	"aradj_ix"      		numeric(18,0) NULL,
	"oldaradj_ix"   		numeric(18,0) NULL,
	"narration"     		varchar(250) NULL,
	"tot_rate"      		numeric(10,2) NULL,
	"tot_amt"       		numeric(10,2) NULL,
	"freight_rbt_rate"      	numeric(10,2) NULL,
	"freight_rbt_amt"       	numeric(10,2) NULL,
	"add_st_sc_rate"        	numeric(12,2) NULL,
	"add_st_sc_amt" 		numeric(12,2) NULL,
	PRIMARY KEY ("inv_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_inv" TO "min_user"
;
CREATE TABLE "min"."tr_inv_item"
(
	"inv_detl_ix"   		numeric(18,0) NOT NULL,
	"inv_ix"        		numeric(18,0) NOT NULL,
	"item_slno"     		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"inchal_detl_ix"        	numeric(18,0) NULL,
	"inv_item_no_of_bales"  	numeric(10,2) NULL,
	"inv_item_no_of_reams"  	numeric(10,2) NULL,
	"inv_item_qnty" 		numeric(10,2) NULL,
	"inv_item_rate" 		numeric(10,2) NOT NULL,
	"inv_item_amt"  		numeric(12,2) NOT NULL,
	"inv_special_discount_rate"     numeric(10,2) NULL,
	"inv_special_discount_amt"      numeric(10,2) NULL,
	"inv_assessable_value"  	numeric(10,2) NULL,
	"inv_excise_amt"        	numeric(10,2) NULL,
	"inv_cess_amt"  		numeric(10,2) NULL,
	"freight_rbt_amt"       	numeric(10,2) NULL,
	"add_pack_rate" 		numeric(10,2) NULL,
	"add_pack_amt"  		numeric(10,2) NULL,
	PRIMARY KEY ("inv_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_inv_item" TO "min_user"
;
CREATE TABLE "min"."tr_inchal_st"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"inchal_ix"     		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"ref_no"        		varchar(15) NULL,
	"inchal_memono" 		varchar(15) NOT NULL,
	"inchal_memodt" 		date NOT NULL,
	"inchal_rrno"   		varchar(15) NULL,
	"inchal_rrdt"   		date NULL,
	"inchal_trname" 		varchar(50) NULL,
	"inchal_rcptdt" 		date NULL,
	"inchal_tot_wt" 		numeric(13,3) NULL,
	"narration"     		varchar(250) NULL,
	"qlty_from"     		varchar(15) NULL,
	"net_amt"       		numeric(12,2) NULL,
	"wagon_no"      		varchar(15) NULL,
	PRIMARY KEY ("inchal_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_inchal_st" TO "min_user"
;
CREATE TABLE "min"."tr_cst_oftk"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"cst_oftk_ix"   		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NULL,
	"qnty"  			numeric(13,2) NULL,
	"trn_date"      		date NULL,
	PRIMARY KEY ("cst_oftk_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_cst_oftk" TO "min_user"
;
CREATE TABLE "min"."tr_crnt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"crnt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"crnt_no"       		varchar(15) NULL,
	"crnt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"drac_ix"       		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NULL,
	"no_of_bales"   		numeric(10,2) NULL,
	"no_of_reams"   		numeric(10,2) NULL,
	"tot_wt"        		numeric(12,2) NULL,
	"particulars"   		varchar(500) NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"aradj_type"    		varchar(15) NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"mill_crnt_type"        	numeric(5,0) NULL,
	"crnt_type"     		varchar(50) NULL,
	PRIMARY KEY ("crnt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_crnt" TO "min_user"
;
CREATE TABLE "min"."tr_drnt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"drnt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"drnt_no"       		varchar(15) NULL,
	"drnt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NULL,
	"crac_ix"       		numeric(18,0) NOT NULL,
	"no_of_bales"   		numeric(10,2) NULL,
	"no_of_reams"   		numeric(10,2) NULL,
	"tot_wt"        		numeric(12,2) NULL,
	"particulars"   		varchar(500) NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"aradj_type"    		varchar(15) NOT NULL,
	"aradj_ix"      		numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"mill_drnt_type"        	numeric(5,0) NULL,
	PRIMARY KEY ("drnt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_drnt" TO "min_user"
;
CREATE TABLE "min"."tr_opbl"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"opbl_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"opbl_docno"    		varchar(15) NOT NULL,
	"opbl_doctype"  		varchar(15) NOT NULL,
	"opbl_docdt"    		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"amt"   			numeric(13,2) NOT NULL,
	"aradj_type"    		varchar(10) NOT NULL,
	"aradj_ix"      		numeric(18,0) NOT NULL,
	"ledger_type"   		varchar(15) NULL,
	PRIMARY KEY ("opbl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_opbl" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_cst"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"rcpt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"amt"   			numeric(13,2) NOT NULL,
	"bankac_ix"     		numeric(18,0) NOT NULL,
	"rcpt_no"       		varchar(15) NULL,
	"chq_no"        		varchar(15) NULL,
	"perticular"    		varchar(250) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"stmt_no"       		varchar(15) NULL,
	"cradj_amt"     		numeric(13,2) NULL,
	"rcpt_amt"      		numeric(13,2) NULL,
	PRIMARY KEY ("rcpt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_cst" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_cst_detl"
(
	"rcpt_detl_ix"  		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"rcpt_slno"     		numeric(5,0) NOT NULL,
	"aradj_ix"      		numeric(18,0) NULL,
	"adj_amt"       		numeric(13,2) NOT NULL,
	"aradj_type"    		varchar(10) NULL,
	"crnt_ix"       		numeric(18,0) NULL,
	"chq_slno"      		numeric(5,0) NULL,
	PRIMARY KEY ("rcpt_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_cst_detl" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_cst_chq_detl"
(
	"chq_detl_ix"   		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"chq_slno"      		numeric(5,0) NOT NULL,
	"chq_no"        		varchar(50) NULL,
	"inst_type"     		varchar(10) NULL,
	"chq_dt"        		date NULL,
	"drawee_bank"   		varchar(50) NULL,
	"amt"   			numeric(13,2) NOT NULL,
	PRIMARY KEY ("chq_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_cst_chq_detl" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_st"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"rcpt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"amt"   			numeric(13,2) NOT NULL,
	"bankac_ix"     		numeric(18,0) NOT NULL,
	"rcpt_no"       		varchar(15) NULL,
	"chq_no"        		varchar(15) NULL,
	"perticular"    		varchar(250) NULL,
	"stmt_no"       		varchar(15) NULL,
	"rcpt_amt"      		numeric(13,2) NULL,
	"cradj_amt"     		numeric(13,2) NULL,
	PRIMARY KEY ("rcpt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_st" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_st_detl"
(
	"rcpt_detl_ix"  		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"rcpt_slno"     		numeric(5,0) NOT NULL,
	"aradj_ix"      		numeric(18,0) NULL,
	"adj_amt"       		numeric(13,2) NOT NULL,
	"aradj_type"    		varchar(10) NULL,
	"crnt_ix"       		numeric(18,0) NULL,
	"chq_slno"      		numeric(5,0) NULL,
	PRIMARY KEY ("rcpt_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_st_detl" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_st_chq_detl"
(
	"chq_detl_ix"   		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"chq_slno"      		numeric(5,0) NOT NULL,
	"chq_no"        		varchar(50) NULL,
	"chq_dt"        		date NULL,
	"drawee_bank"   		varchar(50) NULL,
	"inst_type"     		varchar(10) NULL,
	"amt"   			numeric(13,2) NOT NULL,
	PRIMARY KEY ("chq_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_st_chq_detl" TO "min_user"
;
CREATE TABLE "min"."tr_cst_bill"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"bill_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"doc_no"        		varchar(15) NOT NULL,
	"doc_type"      		varchar(15) NOT NULL,
	"doc_dt"        		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"amt"   			numeric(13,2) NOT NULL,
	"aradj_type"    		varchar(10) NULL,
	"decl_form_no"  		varchar(10) NULL,
	"aradj_ix"      		numeric(18,0) NOT NULL,
	"memono"        		varchar(15) NULL,
	"memodt"        		date NULL,
	"ledg_type"     		numeric(5,0) NULL,
	PRIMARY KEY ("bill_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_cst_bill" TO "min_user"
;
CREATE TABLE "min"."tr_intt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"intt_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"drnt_ix"       		numeric(18,0) NULL,
	"inv_ix"        		numeric(18,0) NULL,
	"rcpt_detl_ix"  		numeric(18,0) NULL,
	"type"  			char(1) NULL,
	"rate"  			numeric(5,2) NULL,
	"days"  			numeric(5,0) NULL,
	"chgbl_amt"     		numeric(12,2) NULL,
	"amt"   			numeric(12,2) NULL,
	"ro_amt"        		numeric(4,2) NULL,
	PRIMARY KEY ("intt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_intt" TO "min_user"
;
CREATE TABLE "min"."tr_cst_bill_detl"
(
	"bill_detl_ix"  		numeric(18,0) NOT NULL,
	"bill_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"qlty_ix"       		numeric(18,0) NULL,
	"qnty"  			numeric(10,2) NULL,
	"co_no" 			varchar(50) NULL,
	"co_dt" 			date NULL,
	"indent_detl_ix"        	numeric(18,0) NULL,
	"itemcd"        		varchar(10) NULL,
	"qlty_group_ix" 		numeric(18,0) NULL,
	PRIMARY KEY ("bill_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_cst_bill_detl" TO "min_user"
;
CREATE TABLE "min"."tr_indent"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"indent_ix"     		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"indent_no"     		varchar(15) NULL,
	"indent_dt"     		date NULL,
	"co_no" 			varchar(15) NULL,
	"cust_ix"       		numeric(18,0) NULL,
	"dely_prd"      		varchar(100) NULL,
	"particulars"   		varchar(250) NULL,
	"consignee"     		varchar(100) NULL,
	"mode_of_trns"  		varchar(100) NULL,
	"lr_details"    		varchar(100) NULL,
	"co_dt" 			date NULL,
	"type"  			varchar(10) NULL,
	PRIMARY KEY ("indent_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_indent" TO "min_user"
;
CREATE TABLE "min"."tr_indent_detl"
(
	"indent_detl_ix"        	numeric(18,0) NOT NULL,
	"indent_ix"     		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"qnty"  			numeric(12,2) NULL,
	"particulars"   		varchar(250) NULL,
	PRIMARY KEY ("indent_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_indent_detl" TO "min_user"
;
CREATE TABLE "min"."tr_rbt_crnt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rbt_ix"        		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"crnt_ix"       		numeric(18,0) NULL,
	"inv_ix"        		numeric(18,0) NULL,
	"rate"  			numeric(5,2) NULL,
	"qnty"  			numeric(12,2) NULL,
	"amt"   			numeric(12,2) NULL,
	"ro_amt"        		numeric(4,2) NULL,
	PRIMARY KEY ("rbt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rbt_crnt" TO "min_user"
;
CREATE TABLE "min"."tr_fa_z"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"fa_ix" 			numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"ref_no"        		varchar(15) NULL,
	"fa_date"       		date NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("fa_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_fa_z" TO "min_user"
;
CREATE TABLE "min"."tr_fa_detl_z"
(
	"fa_ix" 			numeric(18,0) NOT NULL,
	"fa_detl_ix"    		numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"drcr"  			char(1) NOT NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"cq_no" 			varchar(20) NULL,
	"cq_clg_dt"     		date NULL,
	"cost_ix"       		numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_fa_detl_z" TO "min_user"
;
CREATE TABLE "min"."tr_stform"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"stform_ix"     		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"form_slno"     		varchar(15) NULL,
	"type_p_s"      		char(1) NULL,
	"form_no"       		varchar(50) NULL,
	"rcpt_dt"       		date NULL,
	"issu_dt"       		date NULL,
	"notes" 			varchar(500) NULL,
	"tot_amt"       		numeric(14,2) NULL,
	PRIMARY KEY ("stform_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_stform" TO "min_user"
;
CREATE TABLE "min"."tr_stform_detl"
(
	"stform_ix"     		numeric(18,0) NULL,
	"stform_detl_ix"        	numeric(18,0) NOT NULL,
	"slno"  			numeric(18,0) NULL,
	"form_slno"     		varchar(15) NULL,
	"form_no"       		varchar(50) NULL,
	"module_id"     		numeric(4,0) NULL,
	"doc_ix"        		numeric(18,0) NOT NULL,
	"doc_no"        		varchar(15) NULL,
	"doc_dt"        		date NULL,
	"doc_value"     		numeric(14,2) NULL,
	"ord_module_id" 		numeric(4,0) NULL,
	"ord_ix"        		numeric(18,0) NULL,
	"ord_no"        		varchar(25) NULL,
	"ord_dt"        		date NULL,
	PRIMARY KEY ("stform_detl_ix")
)
;

ALTER TABLE "min"."tr_stform_detl" ADD UNIQUE ( "doc_ix"
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_stform_detl" TO "min_user"
;
CREATE TABLE "min"."df_permit"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"permit_ix"     		numeric(18,0) NOT NULL,
	"permit_no"     		varchar(100) NULL,
	"tot_short_qty" 		numeric(14,2) NULL,
	"permit_dt"     		date NULL,
	"chk_post"      		varchar(100) NULL,
	"chk_dt"        		date NULL,
	"tot_qty"       		numeric(14,2) NULL,
	"tot_amt"       		numeric(14,2) NULL,
	PRIMARY KEY ("permit_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_permit" TO "min_user"
;
CREATE TABLE "min"."df_permit_detl"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"permit_ix"     		numeric(18,0) NULL,
	"permit_detl_ix"        	numeric(18,0) NOT NULL,
	"inchal_ix"     		numeric(18,0) NULL,
	"inv_no"        		varchar(100) NULL,
	"qty"   			numeric(14,2) NULL,
	"amt"   			numeric(14,2) NULL,
	"slno"  			numeric(7,0) NULL,
	"short_qty"     		numeric(14,2) NULL,
	PRIMARY KEY ("permit_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_permit_detl" TO "min_user"
;
CREATE TABLE "min"."tr_drnt_2"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"drnt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"drnt_no"       		varchar(15) NULL,
	"drnt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NULL,
	"no_of_bales"   		numeric(10,2) NULL,
	"no_of_reams"   		numeric(10,2) NULL,
	"tot_wt"        		numeric(12,2) NULL,
	"particulars"   		varchar(500) NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"aradj_ix"      		numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"mill_drnt_type"        	numeric(5,0) NULL,
	PRIMARY KEY ("drnt_ix")
)
go
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_drnt_2" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_drnt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"rcpt_dt"       		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"amt"   			numeric(13,2) NOT NULL,
	"bankac_ix"     		numeric(18,0) NOT NULL,
	"perticular"    		varchar(250) NULL,
	"st_cst"        		varchar(15) NULL,
	"stmt_no"       		varchar(15) NULL,
	"rcpt_no"       		varchar(15) NULL,
	"rcpt_amt"      		numeric(12,2) NULL,
	"tds_amt"       		numeric(12,2) NULL,
	PRIMARY KEY ("rcpt_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_drnt" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_drnt_detl"
(
	"rcpt_detl_ix"  		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"rcpt_slno"     		numeric(5,0) NOT NULL,
	"st_dradj_ix"   		numeric(18,0) NULL,
	"cst_dradj_ix"  		numeric(18,0) NULL,
	"adj_amt"       		numeric(13,2) NOT NULL,
	"chq_slno"      		numeric(5,0) NULL,
	PRIMARY KEY ("rcpt_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_drnt_detl" TO "min_user"
;
CREATE TABLE "min"."tr_rcpt_drnt_chq_detl"
(
	"chq_detl_ix"   		numeric(18,0) NOT NULL,
	"rcpt_ix"       		numeric(18,0) NOT NULL,
	"chq_slno"      		numeric(5,0) NOT NULL,
	"chq_no"        		varchar(50) NULL,
	"chq_dt"        		date NULL,
	"drawee_bank"   		varchar(50) NULL,
	"inst_type"     		varchar(10) NULL,
	"amt"   			numeric(13,2) NOT NULL,
	PRIMARY KEY ("chq_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_rcpt_drnt_chq_detl" TO "min_user"
;
CREATE TABLE "min"."tr_intt_2"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"intt_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"drnt_ix"       		numeric(18,0) NULL,
	"inv_ix"        		numeric(18,0) NULL,
	"rcpt_detl_ix"  		numeric(18,0) NULL,
	"type"  			char(1) NULL,
	"rate"  			numeric(5,2) NULL,
	"days"  			numeric(5,0) NULL,
	"chgbl_amt"     		numeric(12,2) NULL,
	"amt"   			numeric(12,2) NULL,
	"ro_amt"        		numeric(4,2) NULL,
	PRIMARY KEY ("intt_ix")
)
;

-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------



ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "prime_book_ix" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "account_head_ix" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "fa_master_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa" ("fa_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "party_ix" ("party_ix") 
	REFERENCES "min"."df_party" ("party_ix")
;

ALTER TABLE "min"."tr_inchal_item_st"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_inchal_item_st"
	ADD FOREIGN KEY "indent_det_ix" ("indent_detl_ix") 
	REFERENCES "min"."tr_indent_detl" ("indent_detl_ix")
;

ALTER TABLE "min"."tr_inchal_item_st"
	ADD FOREIGN KEY "inchal_ix" ("inchal_ix") 
	REFERENCES "min"."tr_inchal_st" ("inchal_ix")
;

ALTER TABLE "min"."tr_dely"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_dely"
	ADD FOREIGN KEY "godown_ix" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix")
;

ALTER TABLE "min"."tr_dely"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

CREATE UNIQUE INDEX "dely_no" ON "min"."tr_dely"
(
	"dely_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_dely_item"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_dely_item"
	ADD FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix") 
	REFERENCES "min"."tr_inchal_item_st" ("inchal_detl_ix")
;

ALTER TABLE "min"."tr_dely_item"
	ADD FOREIGN KEY "dely_ix" ("dely_ix") 
	REFERENCES "min"."tr_dely" ("dely_ix")
;

ALTER TABLE "min"."tr_dely_item"
	ADD FOREIGN KEY "indent_detl_ix" ("indent_detl_ix") 
	REFERENCES "min"."tr_indent_detl" ("indent_detl_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "dely_ix" ("dely_ix") 
	REFERENCES "min"."tr_dely" ("dely_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "godown_ix" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "st_ix" ("st_ix") 
	REFERENCES "min"."df_st" ("st_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_inv"
	ADD FOREIGN KEY "fa_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

CREATE INDEX "inv_aradj_ix" ON "min"."tr_inv"
(
	"aradj_ix" ASC
)
;

CREATE UNIQUE INDEX "inv_no" ON "min"."tr_inv"
(
	"acyear_ix" ASC,
	"inv_no" ASC,
	"st_ix" ASC
)
;

ALTER TABLE "min"."tr_inv_item"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_inv_item"
	ADD FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix") 
	REFERENCES "min"."tr_inchal_item_st" ("inchal_detl_ix")
;

ALTER TABLE "min"."tr_inv_item"
	ADD FOREIGN KEY "inv_ix" ("inv_ix") 
	REFERENCES "min"."tr_inv" ("inv_ix")
;



ALTER TABLE "min"."tr_inchal_st"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_inchal_st"
	ADD FOREIGN KEY "godown_ix" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix")
;

ALTER TABLE "min"."tr_inchal_st"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_cst_oftk"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_cst_oftk"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_cst_oftk"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;


ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "fa_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_crnt"
	ADD FOREIGN KEY "drac_ix" ("drac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

CREATE UNIQUE INDEX "crnt_no" ON "min"."tr_crnt"
(
	"crnt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "fa_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_drnt"
	ADD FOREIGN KEY "drac_ix" ("crac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

CREATE UNIQUE INDEX "drnt_no" ON "min"."tr_drnt"
(
	"drnt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "fa_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_opbl"
	ADD FOREIGN KEY "ac_ix" ("ac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

CREATE UNIQUE INDEX "opbl_docno" ON "min"."tr_opbl"
(
	"opbl_docno" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_cst"
	ADD FOREIGN KEY "bankac_ix" ("bankac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."tr_rcpt_cst"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_rcpt_cst"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_rcpt_cst"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

CREATE UNIQUE INDEX "rcpt_no_cst" ON "min"."tr_rcpt_cst"
(
	"rcpt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_cst_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_cst" ("rcpt_ix")
;

ALTER TABLE "min"."tr_rcpt_cst_detl"
	ADD FOREIGN KEY "crnt_ix" ("crnt_ix") 
	REFERENCES "min"."tr_cst_bill" ("bill_ix")
;

CREATE INDEX "cst_rcpt_aradj_ix" ON "min"."tr_rcpt_cst_detl"
(
	"aradj_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_cst_chq_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_cst" ("rcpt_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "fa_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_rcpt_st"
	ADD FOREIGN KEY "bankac_ix" ("bankac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

CREATE UNIQUE INDEX "rcpt_no_st" ON "min"."tr_rcpt_st"
(
	"rcpt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_st_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_st" ("rcpt_ix")
;

ALTER TABLE "min"."tr_rcpt_st_detl"
	ADD FOREIGN KEY "crnt_ix" ("crnt_ix") 
	REFERENCES "min"."tr_crnt" ("crnt_ix")
;

ALTER TABLE "min"."tr_rcpt_st_chq_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_st" ("rcpt_ix")
;

ALTER TABLE "min"."tr_cst_bill"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_cst_bill"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_cst_bill"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_intt"
	ADD FOREIGN KEY "tr_drnt" ("drnt_ix") 
	REFERENCES "min"."tr_drnt" ("drnt_ix")
;

ALTER TABLE "min"."tr_intt"
	ADD FOREIGN KEY "tr_inv" ("inv_ix") 
	REFERENCES "min"."tr_inv" ("inv_ix")
;

ALTER TABLE "min"."tr_intt"
	ADD FOREIGN KEY "tr_rcpt_st_detl" ("rcpt_detl_ix") 
	REFERENCES "min"."tr_rcpt_st_detl" ("rcpt_detl_ix")
;

ALTER TABLE "min"."tr_cst_bill_detl"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_cst_bill_detl"
	ADD FOREIGN KEY "co_ix" ("bill_ix") 
	REFERENCES "min"."tr_cst_bill" ("bill_ix")
;

ALTER TABLE "min"."tr_cst_bill_detl"
	ADD FOREIGN KEY "indent_detl_ix" ("indent_detl_ix") 
	REFERENCES "min"."tr_indent_detl" ("indent_detl_ix")
;

ALTER TABLE "min"."tr_indent"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_indent"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_indent"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

CREATE UNIQUE INDEX "indent_no" ON "min"."tr_indent"
(
	"indent_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_indent_detl"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_indent_detl"
	ADD FOREIGN KEY "indent_ix" ("indent_ix") 
	REFERENCES "min"."tr_indent" ("indent_ix")
;


ALTER TABLE "min"."tr_rbt_crnt"
	ADD FOREIGN KEY "tr_crnt" ("crnt_ix") 
	REFERENCES "min"."tr_crnt" ("crnt_ix")
;

ALTER TABLE "min"."tr_rbt_crnt"
	ADD FOREIGN KEY "tr_inv" ("inv_ix") 
	REFERENCES "min"."tr_inv" ("inv_ix")
;


ALTER TABLE "min"."tr_fa_z"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co_z" ("co_ix")
;

ALTER TABLE "min"."tr_fa_z"
	ADD FOREIGN KEY "prime_book_ix" ("pb_ix") 
	REFERENCES "min"."df_pb_z" ("pb_ix")
;

ALTER TABLE "min"."tr_fa_detl_z"
	ADD FOREIGN KEY "account_head_ix" ("ac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

ALTER TABLE "min"."tr_fa_detl_z"
	ADD FOREIGN KEY "cost_centre_ix" ("cost_ix") 
	REFERENCES "min"."df_cost_z" ("cost_ix")
;

ALTER TABLE "min"."tr_fa_detl_z"
	ADD FOREIGN KEY "fa_master_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa_z" ("fa_ix")
;

ALTER TABLE "min"."tr_stform"
	ADD FOREIGN KEY "df_co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_stform"
	ADD FOREIGN KEY "df_ac_z" ("ac_ix") 
	REFERENCES "min"."df_ac_z" ("ac_ix")
;

ALTER TABLE "min"."tr_stform_detl"
	ADD FOREIGN KEY "tr_stform" ("stform_ix") 
	REFERENCES "min"."tr_stform" ("stform_ix")
;

ALTER TABLE "min"."df_permit_detl"
	ADD FOREIGN KEY "df_permit" ("permit_ix") 
	REFERENCES "min"."df_permit" ("permit_ix")
;

ALTER TABLE "min"."df_permit_detl"
	ADD FOREIGN KEY "tr_inchal_st" ("inchal_ix") 
	REFERENCES "min"."tr_inchal_st" ("inchal_ix")
;

ALTER TABLE "min"."tr_drnt_2"
	ADD FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."tr_drnt_2"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_drnt_2"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_drnt_2"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

CREATE UNIQUE INDEX "drnt2_no" ON "min"."tr_drnt_2"
(
	"drnt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_drnt"
	ADD FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

ALTER TABLE "min"."tr_rcpt_drnt"
	ADD FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix")
;

ALTER TABLE "min"."tr_rcpt_drnt"
	ADD FOREIGN KEY "bankac_ix" ("bankac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."tr_rcpt_drnt"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

CREATE UNIQUE INDEX "rcpt_no_drnt" ON "min"."tr_rcpt_drnt"
(
	"rcpt_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."tr_rcpt_drnt_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_drnt" ("rcpt_ix")
;

ALTER TABLE "min"."tr_rcpt_drnt_chq_detl"
	ADD FOREIGN KEY "rcpt_ix" ("rcpt_ix") 
	REFERENCES "min"."tr_rcpt_drnt" ("rcpt_ix")
;

ALTER TABLE "min"."tr_intt_2"
	ADD FOREIGN KEY "tr_inv" ("inv_ix") 
	REFERENCES "min"."tr_inv" ("inv_ix")
;

ALTER TABLE "min"."tr_intt_2"
	ADD FOREIGN KEY "tr_drnt_2" ("drnt_ix") 
	REFERENCES "min"."tr_drnt_2" ("drnt_ix")
;

ALTER TABLE "min"."tr_intt_2"
	ADD FOREIGN KEY "tr_rcpt_st_detl" ("rcpt_detl_ix") 
	REFERENCES "min"."tr_rcpt_st_detl" ("rcpt_detl_ix")
;


-------------------------------------------------
--   Create views
-------------------------------------------------


create view   min.vti_itld as select 1 as rec_iss,ch.co_ix,ch.godown_ix,cd.qlty_ix,ch.inchal_rcptdt as itld_dt,ch.inchal_memodt as xitld_dt,ch.inchal_memono as ref_no,isnull(cd.qlty_qnty,0) as qnty,isnull(cd.no_of_bales,0) as bales,isnull(cd.no_of_reams,0) as reams,cd.inchal_ix as doc_hdr_ix,cd.inchal_detl_ix as doc_detl_ix,'tr_inchal_item_st' as source,0 as cust_ix from min.tr_inchal_item_st as cd,min.tr_inchal_st as ch where cd.inchal_ix=ch.inchal_ix union all select 2 as rec_iss,cn.co_ix,cn.godown_ix,cn.qlty_ix,cn.crnt_dt,cn.crnt_dt,cn.crnt_no,isnull(cn.tot_wt,0),isnull(cn.no_of_bales,0),isnull(cn.no_of_reams,0),cn.crnt_ix,0,'tr_crnt',cn.cust_ix from min.tr_crnt as cn union all select 5 as rec_iss,ih.co_ix,ih.godown_ix,id.qlty_ix,ih.inv_dt,ih.inv_dt,ih.inv_no,-isnull(id.inv_item_qnty,0),-isnull(id.inv_item_no_of_bales,0),-isnull(id.inv_item_no_of_reams,0),id.inv_ix,id.inv_detl_ix,'tr_inv_item',ih.cust_ix from min.tr_inv_item as id,min.tr_inv as ih where id.inv_ix=ih.inv_ix union all select 6 as rec_iss,dn.co_ix,dn.godown_ix,dn.qlty_ix,dn.drnt_dt,dn.drnt_dt,dn.drnt_no,-isnull(dn.tot_wt,0),-isnull(dn.no_of_bales,0),-isnull(dn.no_of_reams,0),dn.drnt_ix,0,'tr_drnt',dn.cust_ix from min.tr_drnt as dn
;

create view   min.vdf_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq)
  as(select co_ix,cust_ix,aradj_ix,inv_no,inv_dt,inv_nett_amt,'1'
    from min.tr_inv union all
  select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
    adj_amt*-1.0,'9' from min.tr_rcpt_st key join min.tr_rcpt_st_detl union all
  select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2' from min.tr_drnt union all
  select co_ix,cust_ix,aradj_ix,opbl_docno,opbl_docdt,amt,'0'
    from min.tr_opbl)
;

create view 
  min.vdf_stform_no
  as select distinct st_decl_form_no as form_no from
    min.df_st
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vdf_stform_no" TO "min_user"
;

create view 
  min.vdf_stform_module as
  select(10) as module_id,'Sales' as module_name,'S' as type_p_s from
    SYS.dummy union
  select(20) as module_id,'CST Sales' as module_name,'S' as type_p_s from
    SYS.dummy
;
GRANT SELECT ON "min"."vdf_stform_module" TO "min_user"
;

create view 
  min.vtr_stform_doc_list as
  select(10) as module_id,'S' as type_p_s,
    inv_ix as doc_ix,
    inv_no as doc_no,
    inv_dt as doc_dt,
    inv_nett_amt as doc_value,
    min.tr_inv.co_ix as co_ix,
    min.df_ac_z.ac_ix as ac_ix,
    ac_title,
    min.df_st.st_decl_form_no as form_no,
    pb_cd,
    stform_ix,
    form_slno,
    (10) as ord_module_id,
    0 as ord_ix,' ' as ord_no,
    "date"(null) as ord_dt,' ' as rc_no from
    min.df_cust,
    min.df_st,
    min.df_ac_z,
    min.df_pb_z,
    min.tr_inv left outer join min.tr_stform_detl on min.tr_inv.inv_ix=min.tr_stform_detl.doc_ix where
    min.tr_inv.cust_ix=min.df_cust.cust_ix
    and min.tr_inv.st_ix=min.df_st.st_ix
    and min.df_cust.ac_ix=min.df_ac_z.ac_ix
    and min.tr_inv.pb_ix=min.df_pb_z.pb_ix
    and min.df_st.st_decl_form_no is not null union
  select(20) as module_id,'S' as type_p_s,
    bill_ix as doc_ix,
    min.tr_cst_bill.doc_no as doc_no,
    min.tr_cst_bill.doc_dt as doc_dt,
    amt as doc_value,
    min.tr_cst_bill.co_ix as co_ix,
    min.df_ac_z.ac_ix as ac_ix,
    ac_title,
    min.tr_cst_bill.decl_form_no as form_no,' ' as pb_cd,
    stform_ix,
    form_slno,
    (10) as ord_module_id,
    0 as ord_ix,' ' as ord_no,
    "date"(null) as ord_dt,' ' as rc_no from
    min.df_cust,
    min.df_ac_z,
    min.tr_cst_bill left outer join min.tr_stform_detl on min.tr_cst_bill.bill_ix=min.tr_stform_detl.doc_ix where
    min.tr_cst_bill.cust_ix=min.df_cust.cust_ix
    and min.df_cust.ac_ix=min.df_ac_z.ac_ix
    and min.tr_cst_bill.decl_form_no is not null
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vtr_stform_doc_list" TO "min_user"
;

create view min.vdf_cst_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as(select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1' from min.tr_cst_bill where doc_type not in('C','D') union all select co_ix,cust_ix,aradj_ix,rcpt_no || '/' || rcpt_slno,rcpt_dt,adj_amt*-1.0,'9' from min.tr_rcpt_cst key join min.tr_rcpt_cst_detl)
;
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vdf_cst_adjix" TO "min_user"
;

create view min.vdf_stdrnt_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as(select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2' from min.tr_drnt_2 union all select co_ix,cust_ix,st_dradj_ix,rcpt_no || '/' || rcpt_slno,rcpt_dt,adj_amt*-1.0,'9' from min.tr_rcpt_drnt key join min.tr_rcpt_drnt_detl where tr_rcpt_drnt.st_cst = 'S')
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vdf_stdrnt_adjix" TO "min_user"
;

create view min.vdf_cstdrnt_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as(select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1' from min.tr_cst_bill where tr_cst_bill.doc_type = 'D' union all select co_ix,cust_ix,cst_dradj_ix,rcpt_no || '/' || rcpt_slno,rcpt_dt,adj_amt*-1.0,'9' from min.tr_rcpt_drnt key join min.tr_rcpt_drnt_detl where tr_rcpt_drnt.st_cst = 'C')
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vdf_cstdrnt_adjix" TO "min_user"
;


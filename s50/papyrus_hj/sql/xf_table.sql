

CREATE TABLE "min"."xf_fat_vch_hdr"
(
	"vch_yr"        		tinyint NULL,
	"vch_type"      		smallint NULL,
	"doc_no"        		integer NULL,
	"doc_dt"        		date NULL,
	"vch_no"        		integer NULL,
	"vch_dt"        		date NULL,
	"party" 			char(10) NULL,
	"longnarrat"    		char(60) NULL,
	"subl_cd"       		char(6) NULL,
	"auth_by"       		char(20) NULL,
	"prep_by"       		char(20) NULL,
	"status"        		char(1) NULL,
	"po_no" 			char(10) NULL,
	"po_dt" 			date NULL,
	"cr_vch_yr"     		tinyint NULL,
	"cr_vch_type"   		smallint NULL,
	"cr_doc_no"     		integer NULL
)
go
CREATE TABLE "min"."xf_fat_vch_dt"
(
	"vch_yr"        		tinyint NULL,
	"vch_type"      		smallint NULL,
	"doc_no"        		integer NULL,
	"vch_slno"      		smallint NULL,
	"acct_cd"       		char(8) NULL,
	"refdocno"      		char(10) NULL,
	"narrat"        		char(30) NULL,
	"dr_amt"        		numeric(20,4) NULL,
	"cr_amt"        		numeric(20,4) NULL,
	"cc_cd" 			char(5) NULL,
	"subl_cd"       		char(6) NULL,
	"refdocdt"      		date NULL,
	"tds_gross_amt" 		numeric(10,2) NULL,
	"sir_no"        		char(12) NULL,
	"sir_dt"        		date NULL,
	"spr_no"        		char(12) NULL,
	"spr_dt"        		date NULL,
	"due_dt"        		date NULL,
	"advance"       		numeric(12,2) NULL,
	"sdj_flg"       		char(1) NULL
)
go
CREATE TABLE "min"."xf_mkt_dn_hdr"
(
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"dn_no" 			integer NULL,
	"dn_dt" 			date NULL,
	"dn_type"       		tinyint NULL,
	"srno_hdr"      		numeric(6,0) NULL,
	"party_cd"      		varchar(4) NULL,
	"dn_amt"        		numeric(12,2) NULL,
	"paid_amt"      		numeric(12,2) NULL,
	"used_excess_amt"       	numeric(12,2) NULL,
	"narration"     		varchar(50) NULL
)
go
CREATE TABLE "min"."xf_mkt_dn_dtl"
(
	"srno_hdr"      		numeric(6,0) NULL,
	"srno_dtl"      		tinyint NULL,
	"ledger_type"   		integer NULL,
	"bill_yr"       		integer NULL,
	"bill_no"       		integer NULL,
	"bill_dt"       		date NULL,
	"debit_amt"     		numeric(12,2) NULL,
	"pay_dt"        		date NULL,
	"days"  			smallint NULL,
	"ex_value"      		numeric(12,2) NULL
)
go
CREATE TABLE "min"."xf_mkt_cn_dtl"
(
	"srno_hdr"      		numeric(6,0) NULL,
	"srno_dtl"      		tinyint NULL,
	"ledger_type"   		integer NULL,
	"bill_yr"       		integer NULL,
	"bill_no"       		integer NULL,
	"bill_dt"       		date NULL,
	"party_cd"      		varchar(4) NULL,
	"credit_amt"    		numeric(12,2) NULL
)
go
CREATE TABLE "min"."xf_mkt_cn_hdr"
(
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"cn_no" 			integer NULL,
	"cn_dt" 			date NULL,
	"cn_type"       		tinyint NULL,
	"srno_hdr"      		numeric(6,0) NULL,
	"party_cd"      		varchar(4) NULL,
	"cn_amt"        		numeric(12,2) NULL,
	"used_amt"      		numeric(12,2) NULL,
	"narration"     		varchar(50) NULL
)
go
CREATE TABLE "min"."xf_inv_led_type"
(
	"st_type"       		varchar(15) NOT NULL,
	"ledger_type"   		varchar(15) NOT NULL,
	"qlty_from"     		varchar(15) NOT NULL,
	PRIMARY KEY ("ledger_type")
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."xf_inv_led_type" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."xf_mkt_collect_hdr"
(
	"party_cd"      		varchar(4) NULL,
	"ddchq_dt"      		date NULL,
	"ddchq_no"      		integer NULL,
	"srno_hdr"      		numeric(6,0) NULL,
	"rcpt_no"       		integer NULL,
	"ddchq_flag"    		char(1) NULL,
	"collect_dt"    		date NULL,
	"collect_at"    		char(2) NULL,
	"collect_amt"   		numeric(12,2) NULL,
	"onac_flag"     		char(1) NULL,
	"onac_used_amt" 		numeric(12,2) NULL,
	"bounced_flag"  		char(1) NULL,
	"posted"        		char(1) NULL,
	"ledger_type"   		integer NULL
)
go
CREATE TABLE "min"."xf_mkt_collect_dtl"
(
	"srno_hdr"      		numeric(6,0) NULL,
	"srno_dtl"      		integer NULL,
	"bill_dn_flag"  		char(1) NULL,
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"bill_dn_no"    		integer NULL,
	"bill_dn_dt"    		date NULL,
	"curr_pay_amt"  		numeric(12,2) NULL,
	"posted"        		char(1) NULL,
	"real_no"       		integer NULL,
	"party_cd"      		char(4) NULL
)
go
CREATE TABLE "min"."xf_mkt_adj_hdr"
(
	"doc_type"      		char(1) NULL,
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"doc_no"        		integer NULL,
	"doc_dt"        		date NULL,
	"doc_amt"       		numeric(12,2) NULL,
	"srno_hdr"      		numeric(6,0) NULL,
	"place_code"    		char(3) NULL,
	"adj_dt"        		date NULL,
	"party_cd"      		varchar(4) NULL,
	"posted"        		char(1) NULL
)
go
CREATE TABLE "min"."xf_mkt_adj_dtl"
(
	"srno_hdr"      		numeric(6,0) NULL,
	"srno_dtl"      		integer NULL,
	"bill_dn_flag"  		char(1) NULL,
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"bill_dn_no"    		integer NULL,
	"bill_dn_dt"    		date NULL,
	"curr_adj"      		numeric(12,2) NULL,
	"adj_dt"        		date NULL,
	"posted"        		char(1) NULL
)
go
CREATE TABLE "min"."xf_mkt_oadj_hdr"
(
	"ledger_type"   		integer NULL,
	"party_cd"      		varchar(4) NULL,
	"ddchq_dt"      		date NULL,
	"ddchq_no"      		integer NULL,
	"tds_onac"      		char(1) NULL,
	"ddchq_amt"     		numeric(12,2) NULL,
	"srno_hdr"      		numeric(6,0) NULL,
	"adj_dt"        		date NULL,
	"used_amt"      		numeric(12,2) NULL,
	"place_cd"      		char(3) NULL,
	"posted"        		char(1) NULL
)
go
CREATE TABLE "min"."xf_mkt_oadj_dtl"
(
	"srno_hdr"      		numeric(6,0) NULL,
	"srno_dtl"      		integer NULL,
	"bill_dn_flag"  		char(1) NULL,
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"bill_dn_no"    		integer NULL,
	"bill_dn_dt"    		date NULL,
	"curr_adj"      		numeric(12,2) NULL,
	"adj_dt"        		date NULL,
	"posted"        		char(1) NULL
)
go
CREATE TABLE "min"."xf_inv_chal"
(
	"ledger_type"   		integer NULL,
	"cono"  			integer NULL,
	"lrno"  			varchar(20) NULL,
	"lrdt"  			date NULL,
	"memono"        		integer NULL,
	"memodt"        		date NULL,
	"itemcd"        		varchar(10) NULL,
	"size1" 			numeric(8,2) NULL,
	"size2" 			numeric(8,2) NULL,
	"gsm"   			numeric(8,2) NULL,
	"qty"   			numeric(10,2) NULL,
	"despdt"        		date NULL,
	"stno"  			integer NULL,
	"lot_no"        		integer NULL,
	"bales_from"    		integer NULL,
	"bales_to"      		integer NULL,
	"no_reams_per_bale"     	numeric(8,2) NULL,
	"transp_name"   		varchar(50) NULL,
	"net_amt"       		numeric(14,2) NULL,
	"form"  			char(1) NULL,
	"party_cd"      		varchar(4) NULL,
	"ream_wt"       		numeric(10,3) NULL,
	"unconv_flg"    		varchar(15) NULL,
	"inchal_ix"     		numeric(20,0) NULL,
	"inchal_detl_ix"        	numeric(20,0) NULL,
	"qlty_ix"       		numeric(20,0) NULL,
	"acyear_ix"     		numeric(20,0) NULL,
	"indent_detl_ix"        	numeric(20,0) NULL,
	"cust_ix"       		numeric(20,0) NULL,
	"qlty_from"     		varchar(15) NULL,
	"qlty_group_ix" 		numeric(20,0) NULL
)
go
CREATE TABLE "min"."xf_mkt_inv_hdr"
(
	"ledger_type"   		integer NULL,
	"cur_yr"        		integer NULL,
	"inv_no"        		integer NULL,
	"inv_dt"        		date NULL,
	"srno_hdr"      		numeric(8,0) NULL,
	"rs_flag"       		char(1) NULL,
	"sample"        		char(1) NULL,
	"to_nepal"      		char(1) NULL,
	"ready_stk"     		char(1) NULL,
	"ledger_srno"   		integer NULL,
	"w_bill_no"     		varchar(12) NULL,
	"freight_amt"   		numeric(14,2) NULL,
	"lorry_no"      		varchar(12) NULL,
	"lr_dtls"       		varchar(15) NULL,
	"transp_cd"     		smallint NULL,
	"party_cd"      		varchar(4) NULL,
	"deal_cd"       		varchar(4) NULL,
	"del_addr1"     		varchar(30) NULL,
	"del_addr2"     		varchar(30) NULL,
	"del_addr3"     		varchar(30) NULL,
	"del_city"      		varchar(20) NULL,
	"doc_mode"      		tinyint NULL,
	"due_dt1"       		date NULL,
	"due_dt2"       		date NULL,
	"transp_mode"   		varchar(2) NULL,
	"desp_mode"     		varchar(2) NULL,
	"bank_cd"       		tinyint NULL,
	"insure_amt"    		numeric(14,2) NULL,
	"tax_amt"       		numeric(14,2) NULL,
	"gross_val"     		numeric(14,2) NULL,
	"round_off"     		numeric(5,2) NULL,
	"net_amt"       		numeric(14,2) NULL,
	"total_qty"     		numeric(14,2) NULL,
	"paid_amt"      		numeric(14,2) NULL,
	"used_excess_amt"       	numeric(14,2) NULL,
	"cash_disc"     		numeric(14,2) NULL,
	"cash_disc_adj" 		numeric(14,2) NULL,
	"trad_disc_amt" 		numeric(14,2) NULL,
	"coupon_no"     		smallint NULL,
	"cg_form_no"    		varchar(15) NULL,
	"cg_form_dt"    		date NULL,
	"el_form_no1"   		smallint NULL,
	"el_form_no2"   		smallint NULL,
	"el_form_dt1"   		date NULL,
	"el_form_dt2"   		date NULL,
	"co_dt" 			date NULL,
	"co_no" 			integer NULL,
	"status"        		tinyint NULL,
	"prog_no"       		integer NULL,
	"prog_dt"       		date NULL,
	"pretime"       		varchar(4) NULL,
	"remtime"       		varchar(4) NULL,
	"mod_cd"        		varchar(4) NULL,
	"spl_disc1"     		numeric(14,2) NULL,
	"spl_disc2"     		numeric(14,2) NULL,
	"pla_no"        		varchar(30) NULL,
	"part"  			char(1) NULL,
	"inc_amt"       		numeric(14,2) NULL,
	"fr_rebate_tot" 		numeric(16,2) NULL,
	"spl_disc3_tot" 		numeric(16,2) NULL,
	"spl_disc4_tot" 		numeric(16,2) NULL
)
go
CREATE TABLE "min"."xf_mkt_inv_dtl"
(
	"srno_hdr"      		numeric(8,0) NULL,
	"srno_dtl"      		smallint NULL,
	"prod_cd"       		varchar(4) NULL,
	"gsm"   			numeric(8,2) NULL,
	"spl_cd"        		smallint NULL,
	"rs_flag"       		char(1) NULL,
	"size1" 			numeric(8,2) NULL,
	"size2" 			numeric(8,2) NULL,
	"no_of_reams"   		smallint NULL,
	"sheets_pr_ream"        	smallint NULL,
	"substandard"   		char(1) NULL,
	"danr_flag"     		char(1) NULL,
	"uc_flag"       		char(1) NULL,
	"no_of_bund_reel"       	smallint NULL,
	"ream_wt"       		numeric(10,2) NULL,
	"tot_wt"        		numeric(10,2) NULL,
	"exmill_rate"   		numeric(14,2) NULL,
	"tot_ass_val"   		numeric(14,2) NULL,
	"bed_value_15"  		numeric(14,2) NULL,
	"bed_value_20"  		numeric(14,2) NULL,
	"cess_value"    		numeric(14,2) NULL,
	"trad_disc_amt" 		numeric(14,2) NULL,
	"inv_dtl_amt"   		numeric(14,2) NULL,
	"narration"     		varchar(12) NULL,
	"dtl_inv_dt"    		date NULL,
	"status"        		tinyint NULL,
	"cash_disc"     		numeric(14,2) NULL,
	"spl_disc1"     		numeric(14,2) NULL,
	"spl_disc2"     		numeric(14,2) NULL,
	"inc_amt"       		numeric(14,2) NULL,
	"ass_pmt"       		numeric(14,2) NULL,
	"from_gsm"      		smallint NULL,
	"to_gsm"        		smallint NULL,
	"fr_rebate_amt" 		numeric(16,2) NULL,
	"spl_disc3"     		numeric(16,2) NULL,
	"spl_disc4"     		numeric(16,2) NULL
)
go
CREATE TABLE "min"."xf_inv_to_branch"
(
	"ledger_type"   		integer NULL,
	"cono"  			integer NULL,
	"lrno"  			varchar(20) NULL,
	"lrdt"  			date NULL,
	"memono"        		integer NULL,
	"memodt"        		date NULL,
	"itemcd"        		varchar(10) NULL,
	"size1" 			numeric(8,2) NULL,
	"size2" 			numeric(8,2) NULL,
	"gsm"   			numeric(8,2) NULL,
	"qty"   			numeric(10,2) NULL,
	"despdt"        		date NULL,
	"stno"  			integer NULL,
	"lot_no"        		integer NULL,
	"bales_from"    		integer NULL,
	"bales_to"      		integer NULL,
	"no_reams_per_bale"     	numeric(8,2) NULL,
	"transp_name"   		varchar(50) NULL,
	"net_amt"       		numeric(14,2) NULL,
	"form"  			char(1) NULL,
	"party_cd"      		varchar(4) NULL,
	"ream_wt"       		numeric(10,3) NULL
)
go


//"Indent/C. Order entry transfer"

create table min.xf_indent_hdr
(
	indent_no varchar(15) null,
	indent_dt date null,
	co_no		 varchar(15) null,
	co_dt		 date null,
	cust_cd	 varchar(4) null,
	deal_cd   varchar(4) null
) ;

create table min.xf_indent_detl
(
	srno_hdr	numeric(10,0) null,
	srno_dtl smallint      null,
	qlty_cd	varchar(4)	  null,
	qnty		numeric(12,2) null
) ;

create table min.xf_indent
(
	indent_no 		varchar(15) null,
	indent_dt 		date null,
	co_no		 		varchar(15) null,
	co_dt		 		date null,
	deal_cd	 		varchar(4) null,
	mode_of_trns 	varchar(100) null,
	qlty_mill_cd 	varchar(15) null,
	size1			 	numeric(6,2) null,
	size2			 	numeric(6,2) null,
	gsm			 	numeric(4,0) null,
	ream_wt		 	numeric(8,3) null,
	qnty			 	numeric(12,2) null,
	qlty_ix			numeric(20,0) null,
	indent_detl_ix numeric(20,0) null,
	indent_ix		numeric(20,0) null,
	acyear_ix		numeric(20,0) null,
	dealer_ix		numeric(20,0) null 
);



drop table "min"."xf_inv_chal";

CREATE TABLE "min"."xf_inv_chal"
(
	"ledger_type"   varchar(10) NULL,
	"cono"  			 varchar(15) NULL,
	"lrno"  			varchar(20) NULL,
	"lrdt"  			date NULL,
	"memono"        		varchar(20) NULL,
	"memodt"        		date NULL,
	"itemcd"        		varchar(10) NULL,
	"size1" 			numeric(8,2) NULL,
	"size2" 			numeric(8,2) NULL,
	"gsm"   			numeric(8,2) NULL,
	"qty"   			numeric(10,5) NULL,
	"despdt"        		date NULL,
	"stno"  			varchar(20) NULL,
	"lot_no"        		varchar(20) NULL,
	"bales_from"    		varchar(20) NULL,
	"bales_to"      		varchar(20) NULL,
	"no_reams_per_bale"     	numeric(8,2) NULL,
	"transp_name"   		varchar(50) NULL,
	"net_amt"       		numeric(14,2) NULL,
	"form"  			char(1) NULL,
	"party_cd"      		varchar(4) NULL,
	"ream_wt"       		numeric(10,3) NULL,
	"unconv_flg"    		varchar(15) NULL,
   inchal_ix 		numeric(18,0) ,
   inchal_detl_ix numeric(18,0) ,
   qlty_ix 			numeric(18,0) ,
   acyear_ix 		numeric(18,0) ,
   indent_detl_ix numeric(18,0) ,
   cust_ix 			numeric(18,0) ,
   qlty_from 		varchar(15) ,
   qlty_group_ix 	numeric(18,0)
);
grant all on "min"."xf_inv_chal" to min_user;

drop table min.xf_inv_chal
;
CREATE TABLE "min"."xf_inv_chal"
(
	"ledger_type"   		integer NULL,
	"cono"  			varchar(20) NULL,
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
	"party_cd"      		varchar(4) NULL,
	"ream_wt"       		numeric(10,3) NULL,
	"ass_rate"		numeric(10,2) NULL,
   "ass_value"		numeric(10,2) NULL,
   "excise_amt"		numeric(10,2) NULL,
	"cess_amt"		numeric(10,2) NULL,
	"wagon_no"		varchar(20) NULL,
	"qlty_from"		varchar(20) NULL, 
	"godown_cd"		varchar(20) NULL,
	"supplier_cd"	varchar(20) NULL,
	"unconv_flg"    		varchar(15) NULL,
	"inchal_ix"     		numeric(20,0) NULL,
	"inchal_detl_ix"        	numeric(20,0) NULL,
	"qlty_ix"       		numeric(20,0) NULL,
	"acyear_ix"     		numeric(20,0) NULL,
	"indent_detl_ix"        	numeric(20,0) NULL,
	"cust_ix"       		numeric(20,0) NULL,	
	"qlty_group_ix" 		numeric(20,0) NULL,
	"godown_ix"     		numeric(20,0) NULL,
	"supplier_ix"     		numeric(20,0) NULL, 
)
;
grant all on "min"."xf_inv_chal"  to min_user
;

drop table min.xf_inv_chal_reel_dtl
;
CREATE TABLE "min"."xf_inv_chal_reel_dtl"
(
	"memono"        		integer NULL,
	"memodt"        		date NULL,
	"itemcd"        		varchar(10) NULL,
	"size1" 			numeric(8,2) NULL,
	"size2" 			numeric(8,2) NULL,
	"gsm"   			numeric(8,2) NULL,
	"ream_wt"		numeric(8,2) NULL,
	"rls_slno"    		integer NULL,
	"gross_wt"       		numeric(14,2) NULL,	
	"pkg_matl_wt"		numeric(10,2) NULL,
       	"tare_wt"			numeric(10,2) NULL,
       	"net_wt"			numeric(14,2) NULL,
	"inchal_ix"        		numeric(20,0) NULL,
	"inchal_detl_ix"        	numeric(20,0) NULL,
	"qlty_ix"     	   	numeric(20,0) NULL,
	"reel_ix"     	   	numeric(20,0) NULL,
	"slno"     	   	numeric(5,0) NULL
)
;
grant all on "min"."xf_inv_chal_reel_dtl" to min_user
;


--
-- This command file reloads a database that was unloaded using "dbunload".
--
-- (version:  6.0.3.2747)
--

SET OPTION Statistics          = 3
go
SET OPTION Date_order          = 'YMD'
go
SET OPTION describe_java_format= 'binary'
go


-------------------------------------------------
--   Create userids and grant user permissions
-------------------------------------------------

GRANT CONNECT TO "DBA" IDENTIFIED BY "SQL"
go
GRANT RESOURCE, DBA, SCHEDULE TO "DBA"
go
GRANT CONNECT TO "DBO"
go
GRANT GROUP TO "DBO"
go
GRANT RESOURCE, DBA TO "DBO"
go
GRANT CONNECT TO "min" IDENTIFIED BY ENCRYPTED '\x0D\x04\xC5\xC7\xEB\x71\xBE\xED\x90\xA5\x01\xCB\x24\x4C\x51\xA1\xA0\xFE\x44\x85\x29\x30\x1E\xA2\x58\xC7\x74\x15\x67\x03\x88\x1B\x8D\x2C\x13\x20'
go
GRANT DBA TO "min"
go
GRANT CONNECT TO "minsys" IDENTIFIED BY ENCRYPTED '\xA5\x04\x76\x97\x79\x9D\x3C\x2B\x4A\xE4\xA2\x63\x48\xF5\x8B\x77\x56\xE4\x85\x01\x50\xA2\xD0\x62\x82\xD3\x00\x45\x8D\x81\x83\x80\x83\xFA\xBE\x74'
go
GRANT RESOURCE TO "minsys"
go
GRANT CONNECT TO "min_dev"
go
GRANT GROUP TO "min_dev"
go
GRANT CONNECT TO "min_user"
go
GRANT GROUP TO "min_user"
go
GRANT CONNECT TO "sm" IDENTIFIED BY ENCRYPTED '\x5D\x04\x8D\x09\x84\xC7\x80\xC2\xBF\x2A\x09\xD0\x1D\xA2\xA7\xE9\x83\xDC\x73\x83\x13\x36\x0E\x24\x90\x01\x5B\xA7\x8A\xEB\xF0\x14\x36\x95\x92\x9A'
go
GRANT RESOURCE, DBA TO "sm"
go
GRANT CONNECT TO "mau" IDENTIFIED BY ENCRYPTED '\xED\x04\x22\x06\x26\x67\xBE\x20\x03\xA2\x8E\x73\x7C\x43\x67\xF9\xA0\x01\xEB\x2C\x51\x12\xA1\x37\x14\x8D\x74\x20\x5D\xB8\xED\x90\x48\x85\x4C\xED'
go
commit work
go


-------------------------------------------------
--   Create user-defined types
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Install user-defined classes
-------------------------------------------------

create variable @byte_code long binary
go
drop variable @byte_code
go
commit work
go


-------------------------------------------------
--   Grant user memberships
-------------------------------------------------

GRANT MEMBERSHIP IN GROUP "min_user" TO "min_dev"
go
GRANT MEMBERSHIP IN GROUP "min_dev" TO "sm"
go
GRANT MEMBERSHIP IN GROUP "min_user" TO "mau"
go
commit work
go


-------------------------------------------------
--   Create external servers
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Create tables
-------------------------------------------------

CREATE TABLE "DBA"."pbcattbl"
(
	"pbt_tnam"      		char(129) NOT NULL,
	"pbt_tid"       		integer NULL,
	"pbt_ownr"      		char(129) NOT NULL,
	"pbd_fhgt"      		smallint NULL,
	"pbd_fwgt"      		smallint NULL,
	"pbd_fitl"      		char(1) NULL,
	"pbd_funl"      		char(1) NULL,
	"pbd_fchr"      		smallint NULL,
	"pbd_fptc"      		smallint NULL,
	"pbd_ffce"      		char(18) NULL,
	"pbh_fhgt"      		smallint NULL,
	"pbh_fwgt"      		smallint NULL,
	"pbh_fitl"      		char(1) NULL,
	"pbh_funl"      		char(1) NULL,
	"pbh_fchr"      		smallint NULL,
	"pbh_fptc"      		smallint NULL,
	"pbh_ffce"      		char(18) NULL,
	"pbl_fhgt"      		smallint NULL,
	"pbl_fwgt"      		smallint NULL,
	"pbl_fitl"      		char(1) NULL,
	"pbl_funl"      		char(1) NULL,
	"pbl_fchr"      		smallint NULL,
	"pbl_fptc"      		smallint NULL,
	"pbl_ffce"      		char(18) NULL,
	"pbt_cmnt"      		char(254) NULL
)
go
setuser "DBA" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "DBA"."pbcattbl" TO "PUBLIC"
go
CREATE TABLE "DBA"."pbcatcol"
(
	"pbc_tnam"      		char(129) NOT NULL,
	"pbc_tid"       		integer NULL,
	"pbc_ownr"      		char(129) NOT NULL,
	"pbc_cnam"      		char(129) NOT NULL,
	"pbc_cid"       		smallint NULL,
	"pbc_labl"      		char(254) NULL,
	"pbc_lpos"      		smallint NULL,
	"pbc_hdr"       		char(254) NULL,
	"pbc_hpos"      		smallint NULL,
	"pbc_jtfy"      		smallint NULL,
	"pbc_mask"      		char(31) NULL,
	"pbc_case"      		smallint NULL,
	"pbc_hght"      		smallint NULL,
	"pbc_wdth"      		smallint NULL,
	"pbc_ptrn"      		char(31) NULL,
	"pbc_bmap"      		char(1) NULL,
	"pbc_init"      		char(254) NULL,
	"pbc_cmnt"      		char(254) NULL,
	"pbc_edit"      		char(31) NULL,
	"pbc_tag"       		char(254) NULL
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "DBA"."pbcatcol" TO "PUBLIC"
go
CREATE TABLE "DBA"."pbcatfmt"
(
	"pbf_name"      		char(30) NOT NULL,
	"pbf_frmt"      		char(254) NULL,
	"pbf_type"      		smallint NULL,
	"pbf_cntr"      		integer NULL
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "DBA"."pbcatfmt" TO "PUBLIC"
go
CREATE TABLE "DBA"."pbcatvld"
(
	"pbv_name"      		char(30) NOT NULL,
	"pbv_vald"      		char(254) NULL,
	"pbv_type"      		smallint NULL,
	"pbv_cntr"      		integer NULL,
	"pbv_msg"       		char(254) NULL
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "DBA"."pbcatvld" TO "PUBLIC"
go
CREATE TABLE "DBA"."pbcatedt"
(
	"pbe_name"      		char(30) NOT NULL,
	"pbe_edit"      		char(254) NULL,
	"pbe_type"      		smallint NULL,
	"pbe_cntr"      		integer NULL,
	"pbe_seqn"      		smallint NOT NULL,
	"pbe_flag"      		integer NULL,
	"pbe_work"      		char(32) NULL
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "DBA"."pbcatedt" TO "PUBLIC"
go
CREATE TABLE "sm"."pbcattbl"
(
	"pbt_tnam"      		char(129) NOT NULL,
	"pbt_tid"       		integer NULL,
	"pbt_ownr"      		char(129) NOT NULL,
	"pbd_fhgt"      		smallint NULL,
	"pbd_fwgt"      		smallint NULL,
	"pbd_fitl"      		char(1) NULL,
	"pbd_funl"      		char(1) NULL,
	"pbd_fchr"      		smallint NULL,
	"pbd_fptc"      		smallint NULL,
	"pbd_ffce"      		char(18) NULL,
	"pbh_fhgt"      		smallint NULL,
	"pbh_fwgt"      		smallint NULL,
	"pbh_fitl"      		char(1) NULL,
	"pbh_funl"      		char(1) NULL,
	"pbh_fchr"      		smallint NULL,
	"pbh_fptc"      		smallint NULL,
	"pbh_ffce"      		char(18) NULL,
	"pbl_fhgt"      		smallint NULL,
	"pbl_fwgt"      		smallint NULL,
	"pbl_fitl"      		char(1) NULL,
	"pbl_funl"      		char(1) NULL,
	"pbl_fchr"      		smallint NULL,
	"pbl_fptc"      		smallint NULL,
	"pbl_ffce"      		char(18) NULL,
	"pbt_cmnt"      		char(254) NULL
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "sm"."pbcattbl" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "sm"."pbcatcol"
(
	"pbc_tnam"      		char(129) NOT NULL,
	"pbc_tid"       		integer NULL,
	"pbc_ownr"      		char(129) NOT NULL,
	"pbc_cnam"      		char(129) NOT NULL,
	"pbc_cid"       		smallint NULL,
	"pbc_labl"      		char(254) NULL,
	"pbc_lpos"      		smallint NULL,
	"pbc_hdr"       		char(254) NULL,
	"pbc_hpos"      		smallint NULL,
	"pbc_jtfy"      		smallint NULL,
	"pbc_mask"      		char(31) NULL,
	"pbc_case"      		smallint NULL,
	"pbc_hght"      		smallint NULL,
	"pbc_wdth"      		smallint NULL,
	"pbc_ptrn"      		char(31) NULL,
	"pbc_bmap"      		char(1) NULL,
	"pbc_init"      		char(254) NULL,
	"pbc_cmnt"      		char(254) NULL,
	"pbc_edit"      		char(31) NULL,
	"pbc_tag"       		char(254) NULL
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "sm"."pbcatcol" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "sm"."pbcatfmt"
(
	"pbf_name"      		char(30) NOT NULL,
	"pbf_frmt"      		char(254) NULL,
	"pbf_type"      		smallint NULL,
	"pbf_cntr"      		integer NULL
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "sm"."pbcatfmt" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "sm"."pbcatvld"
(
	"pbv_name"      		char(30) NOT NULL,
	"pbv_vald"      		char(254) NULL,
	"pbv_type"      		smallint NULL,
	"pbv_cntr"      		integer NULL,
	"pbv_msg"       		char(254) NULL
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "sm"."pbcatvld" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "sm"."pbcatedt"
(
	"pbe_name"      		char(30) NOT NULL,
	"pbe_edit"      		char(254) NULL,
	"pbe_type"      		smallint NULL,
	"pbe_cntr"      		integer NULL,
	"pbe_seqn"      		smallint NOT NULL,
	"pbe_flag"      		integer NULL,
	"pbe_work"      		char(32) NULL
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "sm"."pbcatedt" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "minsys"."min_seq"
(
	"seq_name"      		varchar(30) NOT NULL,
	"seq_value"     		numeric(18,0) NOT NULL,
	PRIMARY KEY ("seq_name")
)
go
CREATE TABLE "min"."df_acyear"
(
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"short_yr"      		varchar(50) NOT NULL,
	"long_yr"       		varchar(50) NULL,
	"from_dt"       		date NULL,
	"to_dt" 			date NULL,
	"acyr_closed_yn"        	varchar(3) NULL,
	PRIMARY KEY ("acyear_ix")
)
go
CREATE TABLE "min"."df_co"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"co_cd" 			varchar(15) NULL,
	"co_title"      		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"itax"  			varchar(50) NULL,
	"stax"  			varchar(200) NULL,
	"licence_no"    		varchar(50) NULL,
	PRIMARY KEY ("co_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_co" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."df_acsl_gr"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"acsl_gr_ix"    		numeric(18,0) NOT NULL,
	"acsl_gr_cd"    		varchar(15) NULL,
	"acsl_gr_title" 		varchar(50) NOT NULL,
	"acsl_gr_type"  		char(10) NULL,
	"print_pos"     		numeric(8,4) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("acsl_gr_ix")
)
go
CREATE TABLE "min"."df_cost"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"cost_ix"       		numeric(18,0) NOT NULL,
	"cost_cd"       		varchar(15) NULL,
	"cost_title"    		varchar(50) NOT NULL,
	"cost_type"     		varchar(10) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("cost_ix")
)
go
CREATE TABLE "minsys"."min_const"
(
	"const_ix"      		numeric(18,0) NOT NULL,
	"const_user"    		varchar(50) NOT NULL,
	"const_name"    		varchar(50) NOT NULL,
	"const_value"   		varchar(50) NULL,
	"const_default" 		varchar(50) NULL,
	"const_remarks" 		varchar(100) NULL,
	"co_ix" 			numeric(18,0) NULL,
	PRIMARY KEY ("const_ix")
)
go
CREATE TABLE "min"."df_pb"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"pb_cd" 			varchar(15) NULL,
	"pb_title"      		varchar(50) NOT NULL,
	"pb_type"       		varchar(10) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"dir_entry"     		varchar(3) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("pb_ix")
)
go
CREATE TABLE "min"."tr_fa"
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
go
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
	"cost_ix"       		numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
)
go
CREATE TABLE "min"."df_acgroup"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"acgroup_ix"    		numeric(18,0) NOT NULL,
	"acgroup_cd"    		char(15) NULL,
	"acgroup_title" 		varchar(50) NOT NULL,
	"par_acgroup_ix"        	numeric(18,0) NULL,
	"root_acgroup_ix"       	numeric(18,0) NULL,
	"print_pos"     		numeric(5,0) NULL,
	"cum_title"     		varchar(500) NULL,
	"notes" 			varchar(500) NULL,
	"acgroup_type"  		varchar(50) NULL,
	"incl_remaining"        	char(1) NULL,
	"incl_remaining_KEY"    	varchar(50) NULL,
	PRIMARY KEY ("acgroup_ix")
)
go
CREATE TABLE "min"."df_acgroup_exp"
(
	"acgroup_ix"    		numeric(18,0) NOT NULL,
	"acgroup_title" 		varchar(50) NULL,
	"level_no"      		numeric(2,0) NULL,
	"print_pos"     		numeric(5,0) NULL,
	"incl_remaining"        	char(1) NULL,
	"root_acgroup_ix"       	numeric(18,0) NULL,
	"level1_ix"     		numeric(18,0) NULL,
	"level2_ix"     		numeric(18,0) NULL,
	"level3_ix"     		numeric(18,0) NULL,
	"level4_ix"     		numeric(18,0) NULL,
	"level5_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("acgroup_ix")
)
go
CREATE TABLE "min"."df_acgr"
(
	"acgr_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(18,0) NULL,
	"root_acgroup_ix"       	numeric(18,0) NOT NULL,
	"acgroup_ix"    		numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("acgr_ix")
)
go
CREATE TABLE "min"."d$_acgr_range"
(
	"session_id"    		numeric(18,0) NULL,
	"acgroup_ix"    		numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"unique_val"    		varchar(60) NULL
)
go
CREATE TABLE "min"."df_godown"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"godown_ix"     		numeric(18,0) NOT NULL,
	"godown_cd"     		varchar(15) NULL,
	"godown_title"  		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("godown_ix")
)
go
CREATE TABLE "min"."df_item"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"item_ix"       		numeric(18,0) NOT NULL,
	"item_cd"       		varchar(15) NULL,
	"item_title"    		varchar(50) NOT NULL,
	"item_uom"      		varchar(10) NULL,
	"item_type"     		varchar(10) NULL,
	"min_qnty"      		numeric(20,4) NOT NULL,
	"max_qnty"      		numeric(20,4) NOT NULL,
	"rol_qnty"      		numeric(20,4) NOT NULL,
	"ord_qnty"      		numeric(20,4) NOT NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("item_ix")
)
go
CREATE TABLE "min"."tr_fa_item"
(
	"fa_ix" 			numeric(18,0) NOT NULL,
	"fa_item_ix"    		numeric(18,0) NOT NULL,
	"slno"  			numeric(18,0) NOT NULL,
	"item_ix"       		numeric(18,0) NOT NULL,
	"rcpt_issu"     		varchar(1) NULL,
	"qnty"  			numeric(18,3) NULL,
	"rate"  			numeric(18,2) NULL,
	"gross_value"   		numeric(18,2) NULL,
	"oth_chrg"      		numeric(18,2) NULL,
	"net_value"     		numeric(18,2) NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"itld_ix"       		numeric(18,0) NULL,
	"narration"     		varchar(200) NULL,
	PRIMARY KEY ("fa_item_ix")
)
go
CREATE TABLE "min"."ti_itld"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"itld_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"itld_dt"       		date NOT NULL,
	"item_ix"       		numeric(18,0) NOT NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_ix"        		numeric(18,0) NULL,
	"qnty"  			numeric(20,4) NOT NULL,
	"rate"  			numeric(20,2) NOT NULL,
	"value" 			numeric(20,2) NOT NULL,
	"narration"     		varchar(500) NULL,
	"godown_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("itld_ix")
)
go
CREATE TABLE "min"."df_fa_post"
(
	"fapost_ix"     		numeric(18,0) NOT NULL,
	"module_id"     		varchar(50) NOT NULL,
	"post_id"       		varchar(50) NOT NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"print_summary" 		varchar(50) NULL,
	PRIMARY KEY ("fapost_ix")
)
go
CREATE TABLE "min"."pbcattbl"
(
	"pbt_tnam"      		char(129) NOT NULL,
	"pbt_tid"       		integer NULL,
	"pbt_ownr"      		char(129) NOT NULL,
	"pbd_fhgt"      		smallint NULL,
	"pbd_fwgt"      		smallint NULL,
	"pbd_fitl"      		char(1) NULL,
	"pbd_funl"      		char(1) NULL,
	"pbd_fchr"      		smallint NULL,
	"pbd_fptc"      		smallint NULL,
	"pbd_ffce"      		char(18) NULL,
	"pbh_fhgt"      		smallint NULL,
	"pbh_fwgt"      		smallint NULL,
	"pbh_fitl"      		char(1) NULL,
	"pbh_funl"      		char(1) NULL,
	"pbh_fchr"      		smallint NULL,
	"pbh_fptc"      		smallint NULL,
	"pbh_ffce"      		char(18) NULL,
	"pbl_fhgt"      		smallint NULL,
	"pbl_fwgt"      		smallint NULL,
	"pbl_fitl"      		char(1) NULL,
	"pbl_funl"      		char(1) NULL,
	"pbl_fchr"      		smallint NULL,
	"pbl_fptc"      		smallint NULL,
	"pbl_ffce"      		char(18) NULL,
	"pbt_cmnt"      		char(254) NULL
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."pbcattbl" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "min"."pbcatcol"
(
	"pbc_tnam"      		char(129) NOT NULL,
	"pbc_tid"       		integer NULL,
	"pbc_ownr"      		char(129) NOT NULL,
	"pbc_cnam"      		char(129) NOT NULL,
	"pbc_cid"       		smallint NULL,
	"pbc_labl"      		char(254) NULL,
	"pbc_lpos"      		smallint NULL,
	"pbc_hdr"       		char(254) NULL,
	"pbc_hpos"      		smallint NULL,
	"pbc_jtfy"      		smallint NULL,
	"pbc_mask"      		char(31) NULL,
	"pbc_case"      		smallint NULL,
	"pbc_hght"      		smallint NULL,
	"pbc_wdth"      		smallint NULL,
	"pbc_ptrn"      		char(31) NULL,
	"pbc_bmap"      		char(1) NULL,
	"pbc_init"      		char(254) NULL,
	"pbc_cmnt"      		char(254) NULL,
	"pbc_edit"      		char(31) NULL,
	"pbc_tag"       		char(254) NULL
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."pbcatcol" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "min"."pbcatfmt"
(
	"pbf_name"      		char(30) NOT NULL,
	"pbf_frmt"      		char(254) NULL,
	"pbf_type"      		smallint NULL,
	"pbf_cntr"      		integer NULL
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."pbcatfmt" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "min"."pbcatvld"
(
	"pbv_name"      		char(30) NOT NULL,
	"pbv_vald"      		char(254) NULL,
	"pbv_type"      		smallint NULL,
	"pbv_cntr"      		integer NULL,
	"pbv_msg"       		char(254) NULL
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."pbcatvld" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "min"."pbcatedt"
(
	"pbe_name"      		char(30) NOT NULL,
	"pbe_edit"      		char(254) NULL,
	"pbe_type"      		smallint NULL,
	"pbe_cntr"      		integer NULL,
	"pbe_seqn"      		smallint NOT NULL,
	"pbe_flag"      		integer NULL,
	"pbe_work"      		char(32) NULL
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."pbcatedt" TO "PUBLIC"
go
setuser "DBA" 
go
CREATE TABLE "min"."menu"
(
	"menu_ix"       		numeric(18,0) NOT NULL,
	"parent_menu_ix"        	numeric(18,0) NULL,
	"item"  			varchar(50) NULL,
	"description"   		varchar(50) NULL,
	"window"        		varchar(50) NULL,
	"parm"  			varchar(50) NULL,
	"appl_id"       		varchar(50) NULL,
	PRIMARY KEY ("menu_ix")
)
go
CREATE TABLE "min"."df_ac"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"ac_cd" 			varchar(15) NULL,
	"ac_title"      		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"phone" 			varchar(50) NULL,
	"fax"   			varchar(50) NULL,
	"itax"  			varchar(50) NULL,
	"stax"  			varchar(200) NULL,
	"ac_type"       		char(10) NULL,
	"acsl_gr_ix"    		numeric(18,0) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"print_pos"     		numeric(8,4) NULL,
	"notes" 			varchar(500) NULL,
	"licence_no"    		varchar(50) NULL,
	"agt_cr_limit_amt"      	numeric(12,2) NULL,
	"agt_cr_limit_day"      	numeric(5,0) NULL,
	"agt_comm_rt_cn"        	numeric(7,2) NULL,
	"agt_comm_rt_tc"        	numeric(7,2) NULL,
	"cust_comm_rt"  		numeric(7,2) NULL,
	PRIMARY KEY ("ac_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_ac" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."df_currency"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"currency_ix"   		numeric(18,0) NOT NULL,
	"currency_cd"   		varchar(20) NULL,
	"currency_title"        	varchar(50) NULL,
	"currency_country"      	varchar(50) NULL,
	"tc_exists"     		varchar(3) NULL,
	"notes" 			varchar(500) NULL,
	"cn_sale_ac_ix" 		numeric(18,0) NULL,
	"tc_sale_ac_ix" 		numeric(18,0) NULL,
	"cn_purch_ac_ix"        	numeric(18,0) NULL,
	"tc_purch_ac_ix"        	numeric(18,0) NULL,
	"cn_stmt_ac_ix" 		numeric(18,0) NULL,
	"tc_stmt_ac_ix" 		numeric(18,0) NULL,
	PRIMARY KEY ("currency_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_currency" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."df_currency_exrate"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"exrate_ix"     		numeric(18,0) NOT NULL,
	"currency_ix"   		numeric(18,0) NOT NULL,
	"tc_cn" 			varchar(3) NULL,
	"exrate_dt"     		date NULL,
	"exrate_sale"   		numeric(8,3) NULL,
	"exrate_purch"  		numeric(8,3) NULL,
	"exrate_remit"  		numeric(8,3) NULL,
	"notes" 			varchar(500) NULL,
	"exrate_unit"   		numeric(7,2) NULL,
	PRIMARY KEY ("exrate_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_currency_exrate" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_sale"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"sale_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"sale_type"     		varchar(20) NULL,
	"docno" 			varchar(20) NOT NULL,
	"docdt" 			date NULL,
	"agent_ix"      		numeric(18,0) NULL,
	"cust_ix"       		numeric(18,0) NULL,
	"cust_name"     		varchar(50) NULL,
	"cust_address"  		varchar(200) NULL,
	"cust_nationality"      	varchar(50) NULL,
	"cust_destination"      	varchar(100) NULL,
	"cust_tkt_no"   		varchar(50) NULL,
	"cust_journey_dt"       	date NULL,
	"cust_stay_prd" 		varchar(20) NULL,
	"pass_no"       		varchar(20) NULL,
	"pass_issu_dt"  		date NULL,
	"pass_issu_place"       	varchar(50) NULL,
	"pass_valid_upto"       	date NULL,
	"tot_examt_value"       	numeric(15,2) NULL,
	"ag_tot_comm_amt"       	numeric(15,2) NULL,
	"tot_amt"       		numeric(15,2) NULL,
	"cust_tot_comm_amt"     	numeric(15,2) NULL,
	"chq_details"   		varchar(200) NULL,
	"sale_exe_ix"   		numeric(18,0) NULL,
	"notes" 			varchar(500) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"adj_ix"        		numeric(18,0) NULL,
	"spons_org"     		varchar(100) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"chq_no"        		varchar(20) NULL,
	"dealer_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("sale_ix")
)
go

ALTER TABLE "min"."tr_sale" ADD UNIQUE ( "docno", "acyear_ix"
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_sale" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_sale_detl"
(
	"sale_detl_ix"  		numeric(18,0) NOT NULL,
	"sale_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"currency_ix"   		numeric(18,0) NULL,
	"tc_cn" 			varchar(3) NULL,
	"quota" 			varchar(5) NULL,
	"tc_preffix"    		varchar(10) NULL,
	"tc_fr_no"      		varchar(20) NULL,
	"tc_to_no"      		varchar(20) NULL,
	"tc_denomination"       	numeric(7,2) NULL,
	"tc_qnty"       		numeric(7,2) NULL,
	"rt_basis"      		varchar(10) NULL,
	"ag_comm_rt"    		numeric(7,2) NULL,
	"ag_comm_amt"   		numeric(15,2) NULL,
	"cust_comm_rt"  		numeric(7,2) NULL,
	"cust_comm_amt" 		numeric(15,2) NULL,
	"examt" 			numeric(15,2) NULL,
	"exrate_sale"   		numeric(8,3) NULL,
	"examt_value"   		numeric(15,2) NULL,
	"purch_detl_ix" 		numeric(18,0) NULL,
	"tcno_ix"       		numeric(18,0) NULL,
	"remit_qnty"    		numeric(18,0) NULL,
	PRIMARY KEY ("sale_detl_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_sale_detl" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_remit"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"remit_ix"      		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"docno" 			varchar(20) NULL,
	"docdt" 			date NULL,
	"banker_ix"     		numeric(18,0) NULL,
	"tot_examt_value"       	numeric(15,2) NULL,
	"othr_amt"      		numeric(10,2) NULL,
	"tot_amt"       		numeric(15,2) NULL,
	"chq_detials"   		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"adj_ix"        		numeric(18,0) NULL,
	PRIMARY KEY ("remit_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_remit" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_remit_detl"
(
	"remit_detl_ix" 		numeric(18,0) NOT NULL,
	"remit_ix"      		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"sale_detl_ix"  		numeric(18,0) NULL,
	"currency_ix"   		numeric(18,0) NULL,
	"tc_cn" 			varchar(3) NULL,
	"tc_preffix"    		varchar(10) NULL,
	"tc_fr_no"      		varchar(20) NULL,
	"tc_to_no"      		varchar(20) NULL,
	"tc_denomination"       	numeric(7,2) NULL,
	"tc_qnty"       		numeric(7,2) NULL,
	"examt" 			numeric(15,2) NULL,
	"exrate_remit"  		numeric(8,3) NULL,
	"examt_value"   		numeric(15,2) NULL,
	PRIMARY KEY ("remit_detl_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_remit_detl" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_purch"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"purch_ix"      		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"purch_type"    		varchar(20) NULL,
	"docno" 			varchar(20) NOT NULL,
	"docdt" 			date NULL,
	"agent_ix"      		numeric(18,0) NULL,
	"cust_ix"       		numeric(18,0) NULL,
	"cust_name"     		varchar(50) NULL,
	"cust_address"  		varchar(200) NULL,
	"cust_nationality"      	varchar(50) NULL,
	"pass_no"       		varchar(20) NULL,
	"pass_issu_dt"  		date NULL,
	"pass_issu_place"       	varchar(50) NULL,
	"pass_valid_upto"       	date NULL,
	"ag_tot_comm_amt"       	numeric(15,2) NULL,
	"cust_tot_comm_amt"     	numeric(15,2) NULL,
	"tot_examt_value"       	numeric(15,2) NULL,
	"tot_amt"       		numeric(15,2) NULL,
	"notes" 			varchar(500) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"adj_ix"        		numeric(18,0) NULL,
	"chq_details"   		varchar(200) NULL,
	"chq_no"        		varchar(20) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"purch_exe_ix"  		numeric(18,0) NULL,
	"dealer_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("purch_ix")
)
go

ALTER TABLE "min"."tr_purch" ADD UNIQUE ( "docno", "acyear_ix"
)
go
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_purch" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_purch_detl"
(
	"purch_detl_ix" 		numeric(18,0) NOT NULL,
	"purch_ix"      		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"currency_ix"   		numeric(18,0) NULL,
	"tc_cn" 			varchar(3) NULL,
	"tc_preffix"    		varchar(10) NULL,
	"tc_fr_no"      		varchar(20) NULL,
	"tc_to_no"      		varchar(20) NULL,
	"rt_basis"      		varchar(10) NULL,
	"ag_comm_rt"    		numeric(7,2) NULL,
	"ag_comm_amt"   		numeric(15,2) NULL,
	"cust_comm_rt"  		numeric(7,2) NULL,
	"cust_comm_amt" 		numeric(15,2) NULL,
	"tc_denomination"       	numeric(7,2) NULL,
	"tc_qnty"       		numeric(7,2) NULL,
	"examt" 			numeric(15,2) NULL,
	"exrate_purch"  		numeric(8,3) NULL,
	"examt_value"   		numeric(15,2) NULL,
	"sale_detl_ix"  		numeric(18,0) NULL,
	"surd_qnty"     		numeric(18,0) NULL,
	PRIMARY KEY ("purch_detl_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_purch_detl" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_surdr"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"surdr_ix"      		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"docno" 			varchar(20) NULL,
	"docdt" 			date NULL,
	"dealer_ix"     		numeric(18,0) NULL,
	"tot_examt_value"       	numeric(15,2) NULL,
	"othr_amt"      		numeric(10,2) NULL,
	"tot_amt"       		numeric(15,2) NULL,
	"chq_detials"   		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"adj_ix"        		numeric(18,0) NULL,
	PRIMARY KEY ("surdr_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_surdr" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_surdr_detl"
(
	"surdr_detl_ix" 		numeric(18,0) NOT NULL,
	"surdr_ix"      		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"purch_detl_ix" 		numeric(18,0) NULL,
	"currency_ix"   		numeric(18,0) NULL,
	"tc_cn" 			varchar(3) NULL,
	"tc_preffix"    		varchar(10) NULL,
	"tc_fr_no"      		varchar(20) NULL,
	"tc_to_no"      		varchar(20) NULL,
	"tc_denomination"       	numeric(7,2) NULL,
	"tc_qnty"       		numeric(7,2) NULL,
	"examt" 			numeric(15,2) NULL,
	"exrate_surdr"  		numeric(8,3) NULL,
	"examt_value"   		numeric(15,2) NULL,
	PRIMARY KEY ("surdr_detl_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_surdr_detl" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."df_sale_exe"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"sale_exe_ix"   		numeric(18,0) NOT NULL,
	"sale_exe_cd"   		varchar(15) NULL,
	"sale_exe_title"        	varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("sale_exe_ix")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_sale_exe" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."df_country"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"country"       		varchar(100) NOT NULL,
	"nationality"   		varchar(100) NULL,
	PRIMARY KEY ("country")
)
go
setuser "DBA" 
go
setuser "sm" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_country" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tmp_daily_summ"
(
	"session_id"    		numeric(18,0) NULL,
	"curry_ix"      		numeric(18,0) NULL,
	"purch_open_bal"        	numeric(15,2) NULL,
	"sale_open_bal" 		numeric(15,2) NULL,
	"curry_purch_pub"       	numeric(15,2) NULL,
	"curry_purch_ad"        	numeric(15,2) NULL,
	"curry_purch_ffmc"      	numeric(15,2) NULL,
	"curry_purch_rmc"       	numeric(15,2) NULL,
	"curry_purch_abroad"    	numeric(15,2) NULL,
	"curry_sale_pub"        	numeric(15,2) NULL,
	"curry_sale_ad" 		numeric(15,2) NULL,
	"curry_sale_ffmc"       	numeric(15,2) NULL,
	"curry_sale_abroad"     	numeric(15,2) NULL
)
go
CREATE TABLE "min"."tr_currency_exrate"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"exrt_ix"       		numeric(18,0) NOT NULL,
	"exrate_ix"     		numeric(18,0) NOT NULL,
	"currency_ix"   		numeric(18,0) NOT NULL,
	"tc_cn" 			varchar(3) NULL,
	"exrate_dt"     		datetime,
	"exrate_sale"   		numeric(8,3) NULL,
	"exrate_purch"  		numeric(8,3) NULL,
	"exrate_remit"  		numeric(8,3) NULL,
	"exrate_unit"   		numeric(7,2) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("exrt_ix")
)
go
CREATE TABLE "min"."df_tcno"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"currency_ix"   		numeric(18,0) NULL,
	"tcno_ix"       		numeric(18,0) NOT NULL,
	"tc_preffix"    		varchar(10) NULL,
	"tc_fr_no"      		varchar(20) NULL,
	"tc_to_no"      		varchar(20) NULL,
	"tc_denomination"       	numeric(7,2) NULL,
	"tc_qnty"       		numeric(7,2) NULL,
	"bank_ref_no"   		varchar(50) NULL,
	"bank_ref_dt"   		date NULL,
	"notes" 			varchar(500) NULL,
	"sold_qnty"     		numeric(18,0) NULL,
	PRIMARY KEY ("tcno_ix")
)
go
commit work
go


-------------------------------------------------
--   Reload data
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------


CREATE UNIQUE INDEX "pbcatt_x" ON "DBA"."pbcattbl"
(
	"pbt_tnam" ASC,
	"pbt_ownr" ASC
)
go

CREATE UNIQUE INDEX "pbcatc_x" ON "DBA"."pbcatcol"
(
	"pbc_tnam" ASC,
	"pbc_ownr" ASC,
	"pbc_cnam" ASC
)
go

CREATE UNIQUE INDEX "pbcatf_x" ON "DBA"."pbcatfmt"
(
	"pbf_name" ASC
)
go

CREATE UNIQUE INDEX "pbcatv_x" ON "DBA"."pbcatvld"
(
	"pbv_name" ASC
)
go

CREATE UNIQUE INDEX "pbcate_x" ON "DBA"."pbcatedt"
(
	"pbe_name" ASC,
	"pbe_seqn" ASC
)
go

CREATE UNIQUE INDEX "pbcatt_x" ON "sm"."pbcattbl"
(
	"pbt_tnam" ASC,
	"pbt_ownr" ASC
)
go

CREATE UNIQUE INDEX "pbcatc_x" ON "sm"."pbcatcol"
(
	"pbc_tnam" ASC,
	"pbc_ownr" ASC,
	"pbc_cnam" ASC
)
go

CREATE UNIQUE INDEX "pbcatf_x" ON "sm"."pbcatfmt"
(
	"pbf_name" ASC
)
go

CREATE UNIQUE INDEX "pbcatv_x" ON "sm"."pbcatvld"
(
	"pbv_name" ASC
)
go

CREATE UNIQUE INDEX "pbcate_x" ON "sm"."pbcatedt"
(
	"pbe_name" ASC,
	"pbe_seqn" ASC
)
go

CREATE UNIQUE INDEX "df_acyear unique (short_yr)" ON "min"."df_acyear"
(
	"short_yr" ASC
)
go

CREATE UNIQUE INDEX "df_co unique (co_cd)" ON "min"."df_co"
(
	"co_cd" ASC
)
go

CREATE UNIQUE INDEX "df_co unique (co_title)" ON "min"."df_co"
(
	"co_title" ASC
)
go

CREATE UNIQUE INDEX "acsl_gr_cd" ON "min"."df_acsl_gr"
(
	"acsl_gr_cd" ASC
)
go

CREATE UNIQUE INDEX "acsl_gr_title" ON "min"."df_acsl_gr"
(
	"acsl_gr_title" ASC
)
go

CREATE UNIQUE INDEX "df_cost unique (cost_cd)" ON "min"."df_cost"
(
	"cost_cd" ASC
)
go

CREATE UNIQUE INDEX "df_cost unique (cost_title)" ON "min"."df_cost"
(
	"cost_title" ASC
)
go

ALTER TABLE "minsys"."min_const"
	ADD FOREIGN KEY "df_co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

CREATE UNIQUE INDEX "df_pb unique (pb_cd)" ON "min"."df_pb"
(
	"pb_cd" ASC
)
go

CREATE UNIQUE INDEX "df_pb unique (pb_title)" ON "min"."df_pb"
(
	"pb_title" ASC
)
go

ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "prime_book_ix" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
go

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "fa_master_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa" ("fa_ix")
go

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "cost_centre_ix" ("cost_ix") 
	REFERENCES "min"."df_cost" ("cost_ix")
go

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "fk3_ac_ix" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

CREATE UNIQUE INDEX "df_acgroup unique (incl_remaining_KEY)" ON "min"."df_acgroup"
(
	"incl_remaining_KEY" ASC
)
go

ALTER TABLE "min"."df_acgr"
	ADD FOREIGN KEY "account_group_ix" ("acgroup_ix") 
	REFERENCES "min"."df_acgroup" ("acgroup_ix")
go

CREATE UNIQUE INDEX "df_acgr unique ( ac_ix, root_acgroup_ix )" ON "min"."df_acgr"
(
	"ac_ix" ASC,
	"root_acgroup_ix" ASC
)
go

CREATE UNIQUE INDEX "df_godown unique (godown_cd)" ON "min"."df_godown"
(
	"godown_cd" ASC
)
go

CREATE UNIQUE INDEX "df_godown unique (godown_title)" ON "min"."df_godown"
(
	"godown_title" ASC
)
go

CREATE UNIQUE INDEX "itemcd" ON "min"."df_item"
(
	"item_cd" ASC
)
go

CREATE UNIQUE INDEX "itemtitle" ON "min"."df_item"
(
	"item_title" ASC
)
go

ALTER TABLE "min"."tr_fa_item"
	ADD FOREIGN KEY "item_fk" ("item_ix") 
	REFERENCES "min"."df_item" ("item_ix")
go

ALTER TABLE "min"."tr_fa_item"
	ADD FOREIGN KEY "godown_fk" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix")
go

ALTER TABLE "min"."tr_fa_item"
	ADD FOREIGN KEY "fa_fk" ("fa_ix") 
	REFERENCES "min"."tr_fa" ("fa_ix")
go

ALTER TABLE "min"."ti_itld"
	ADD FOREIGN KEY "co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."ti_itld"
	ADD FOREIGN KEY "item" ("item_ix") 
	REFERENCES "min"."df_item" ("item_ix")
go

ALTER TABLE "min"."df_fa_post"
	ADD FOREIGN KEY "df_pb" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
go

CREATE UNIQUE INDEX "df_fa_post unique (module_id,post_id)" ON "min"."df_fa_post"
(
	"module_id" ASC,
	"post_id" ASC
)
go

CREATE UNIQUE INDEX "pbcatt_x" ON "min"."pbcattbl"
(
	"pbt_tnam" ASC,
	"pbt_ownr" ASC
)
go

CREATE UNIQUE INDEX "pbcatc_x" ON "min"."pbcatcol"
(
	"pbc_tnam" ASC,
	"pbc_ownr" ASC,
	"pbc_cnam" ASC
)
go

CREATE UNIQUE INDEX "pbcatf_x" ON "min"."pbcatfmt"
(
	"pbf_name" ASC
)
go

CREATE UNIQUE INDEX "pbcatv_x" ON "min"."pbcatvld"
(
	"pbv_name" ASC
)
go

CREATE UNIQUE INDEX "pbcate_x" ON "min"."pbcatedt"
(
	"pbe_name" ASC,
	"pbe_seqn" ASC
)
go

CREATE UNIQUE INDEX "ac_cd" ON "min"."df_ac"
(
	"ac_cd" ASC
)
go

CREATE UNIQUE INDEX "ac_title" ON "min"."df_ac"
(
	"ac_title" ASC
)
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk1_currency_ix" ("cn_sale_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk2_currency_ix" ("tc_sale_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk3_currency_ix" ("cn_purch_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk4_currency_ix" ("tc_purch_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk5_currency_ix" ("cn_stmt_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_currency"
	ADD FOREIGN KEY "fk6_currency_ix" ("tc_stmt_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

CREATE UNIQUE INDEX "currency_cd" ON "min"."df_currency"
(
	"currency_cd" ASC
)
go

CREATE UNIQUE INDEX "currency_title" ON "min"."df_currency"
(
	"currency_title" ASC
)
go

ALTER TABLE "min"."df_currency_exrate"
	ADD FOREIGN KEY "fk1_currency_ix" ("currency_ix") 
	REFERENCES "min"."df_currency" ("currency_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "fk1_sale_ix" ("sale_exe_ix") 
	REFERENCES "min"."df_sale_exe" ("sale_exe_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "fk_12" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "fk_delr_ix" ("dealer_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "sale_ag" ("agent_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "sale_cust" ("cust_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "sale_co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "fk1_sd_pd_ix" ("purch_detl_ix") 
	REFERENCES "min"."tr_purch_detl" ("purch_detl_ix")
go

ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "fk_delr_ix" ("tcno_ix") 
	REFERENCES "min"."df_tcno" ("tcno_ix")
go

ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "saldetl" ("sale_ix") 
	REFERENCES "min"."tr_sale" ("sale_ix")
go

ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "saldetl_curry" ("currency_ix") 
	REFERENCES "min"."df_currency" ("currency_ix")
go

CREATE INDEX "tc_from_no_sale" ON "min"."tr_sale_detl"
(
	"tc_preffix" ASC,
	"tc_fr_no" ASC
)
go

CREATE INDEX "tc_to_no_sale" ON "min"."tr_sale_detl"
(
	"tc_preffix" ASC,
	"tc_to_no" ASC
)
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "fk_12" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "fk2_pslexe_ix" ("purch_exe_ix") 
	REFERENCES "min"."df_sale_exe" ("sale_exe_ix")
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "fk_delr_ix" ("dealer_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "purch_ag" ("agent_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "purch_cust" ("cust_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_purch"
	ADD FOREIGN KEY "purch_co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_purch_detl"
	ADD FOREIGN KEY "fk1_pd_sd_ix" ("sale_detl_ix") 
	REFERENCES "min"."tr_sale_detl" ("sale_detl_ix")
go

ALTER TABLE "min"."tr_purch_detl"
	ADD FOREIGN KEY "purchdetl_curry" ("currency_ix") 
	REFERENCES "min"."df_currency" ("currency_ix")
go

ALTER TABLE "min"."tr_purch_detl"
	ADD FOREIGN KEY "purchdetl" ("purch_ix") 
	REFERENCES "min"."tr_purch" ("purch_ix")
go

CREATE INDEX "tr_to_no_purc" ON "min"."tr_purch_detl"
(
	"tc_preffix" ASC,
	"tc_to_no" ASC
)
go

CREATE INDEX "tc_from_no_purc" ON "min"."tr_purch_detl"
(
	"tc_preffix" ASC,
	"tc_fr_no" ASC
)
go

CREATE UNIQUE INDEX "sale_exe_cd" ON "min"."df_sale_exe"
(
	"sale_exe_cd" ASC
)
go

CREATE UNIQUE INDEX "sale_exe_title" ON "min"."df_sale_exe"
(
	"sale_exe_title" ASC
)
go

CREATE UNIQUE INDEX "country" ON "min"."df_country"
(
	"country" ASC
)
go

ALTER TABLE "min"."tr_currency_exrate"
	ADD FOREIGN KEY "df_currency_exrate" ("exrate_ix") 
	REFERENCES "min"."df_currency_exrate" ("exrate_ix")
go

ALTER TABLE "min"."df_tcno"
	ADD FOREIGN KEY "fk_tcno_curry_ix" ("currency_ix") 
	REFERENCES "min"."df_currency" ("currency_ix")
go

CREATE INDEX "tc_from_no_tcno" ON "min"."df_tcno"
(
	"tc_preffix" ASC,
	"tc_fr_no" ASC
)
go

CREATE INDEX "tc_to_no_tcno" ON "min"."df_tcno"
(
	"tc_preffix" ASC,
	"tc_to_no" ASC
)
go
commit work
go


-------------------------------------------------
--   Create functions
-------------------------------------------------

setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Create views
-------------------------------------------------


create view min.vd$_acgr_range as select distinct session_id,ac_ix from min.d$_acgr_range
go
commit work
go


-------------------------------------------------
--   Create user messages
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Create procedures
-------------------------------------------------

setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Create triggers
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Create SQL remote definitions
-------------------------------------------------

CREATE REMOTE TYPE "FILE" ADDRESS ''
go
CREATE REMOTE TYPE "MAPI" ADDRESS ''
go
CREATE REMOTE TYPE "VIM" ADDRESS ''
go
CREATE REMOTE TYPE "SMTP" ADDRESS ''
go
CREATE REMOTE TYPE "FTP" ADDRESS ''
go
commit work
go


-------------------------------------------------
--   Remove SQL remote definitions
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Repserver Commit Offsets
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Check view definitions
-------------------------------------------------

GRANT CONNECT TO "DBA" IDENTIFIED BY ENCRYPTED '\xE7\x6B\x24\xE7\xF8\x6D\x88\xBF\x0A\x66\x1D\x9A\xF4\x7E\xD8\xDF\xCF\x4C\x66\x68\x7E\x01\x6E\xDF\x51\x5F\x88\x2A\xE0\xE5\xD6\x77\x59\xC3\xE0\xAC'
go
commit work
go


-------------------------------------------------
--   Create integrated logins
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Set option values
-------------------------------------------------


SET OPTION Statistics =
go
SET OPTION Date_order =
go
SET OPTION describe_java_format=
go


--
--SQL Option Statements for user 
--

SET OPTION "PUBLIC"."Blocking" = 'On'
go
SET OPTION "PUBLIC"."Checkpoint_time" = '60'
go
SET OPTION "PUBLIC"."Conversion_error" = 'On'
go
SET OPTION "PUBLIC"."Timestamp_format" = 'YYYY-MM-DD HH:NN:SS.SSS'
go
SET OPTION "PUBLIC"."Time_format" = 'HH:NN:SS.SSS'
go
SET OPTION "PUBLIC"."Date_format" = 'YYYY-MM-DD'
go
SET OPTION "PUBLIC"."Date_order" = 'YMD'
go
SET OPTION "PUBLIC"."Isolation_level" = '0'
go
SET OPTION "PUBLIC"."Precision" = '30'
go
SET OPTION "PUBLIC"."Recovery_time" = '2'
go
SET OPTION "PUBLIC"."Replicate_all" = 'Off'
go
SET OPTION "PUBLIC"."Row_counts" = 'Off'
go
SET OPTION "PUBLIC"."Scale" = '6'
go
SET OPTION "PUBLIC"."Thread_count" = '0'
go
SET OPTION "PUBLIC"."Wait_for_commit" = 'Off'
go
SET OPTION "PUBLIC"."Quoted_identifier" = 'On'
go
SET OPTION "PUBLIC"."Allow_nulls_by_default" = 'On'
go
SET OPTION "PUBLIC"."Automatic_timestamp" = 'Off'
go
SET OPTION "PUBLIC"."Query_plan_on_open" = 'Off'
go
SET OPTION "PUBLIC"."Cooperative_commits" = 'On'
go
SET OPTION "PUBLIC"."Cooperative_commit_timeout" = '250'
go
SET OPTION "PUBLIC"."Delayed_commits" = 'Off'
go
SET OPTION "PUBLIC"."Delayed_commit_timeout" = '500'
go
SET OPTION "PUBLIC"."Non_keywords" = ''
go
SET OPTION "PUBLIC"."ANSI_blanks" = 'Off'
go
SET OPTION "PUBLIC"."Auto_commit" = 'Off'
go
SET OPTION "PUBLIC"."Auto_refetch" = 'On'
go
SET OPTION "PUBLIC"."Bell" = 'On'
go
SET OPTION "PUBLIC"."Commit_on_exit" = 'On'
go
SET OPTION "PUBLIC"."Echo" = 'On'
go
SET OPTION "PUBLIC"."Headings" = 'On'
go
SET OPTION "PUBLIC"."Input_format" = 'ASCII'
go
SET OPTION "PUBLIC"."ISQL_log" = ''
go
SET OPTION "PUBLIC"."NULLS" = '(NULL)'
go
SET OPTION "PUBLIC"."On_error" = 'Prompt'
go
SET OPTION "PUBLIC"."Output_format" = 'ASCII'
go
SET OPTION "PUBLIC"."Output_length" = '0'
go
SET OPTION "PUBLIC"."Screen_format" = 'Text'
go
SET OPTION "PUBLIC"."Statistics" = '3'
go
SET OPTION "PUBLIC"."Truncation_length" = '30'
go
SET OPTION "PUBLIC"."Command_delimiter" = ';'
go
SET OPTION "PUBLIC"."Verify_all_columns" = 'Off'
go
SET OPTION "PUBLIC"."Delete_old_logs" = 'Off'
go
SET OPTION "PUBLIC"."Lock_rejected_rows" = 'Off'
go
SET OPTION "PUBLIC"."Login_procedure" = 'sp_login_environment'
go
SET OPTION "PUBLIC"."On_tsql_error" = 'Conditional'
go
SET OPTION "PUBLIC"."Thread_stack" = '4096'
go
SET OPTION "PUBLIC"."Thread_swaps" = '18'
go
SET OPTION "PUBLIC"."SQL_flagger_error_level" = 'W'
go
SET OPTION "PUBLIC"."SQL_flagger_warning_level" = 'W'
go
SET OPTION "PUBLIC"."Ansi_integer_overflow" = 'Off'
go
SET OPTION "PUBLIC"."String_rtruncation" = 'Off'
go
SET OPTION "PUBLIC"."Divide_by_zero_error" = 'On'
go
SET OPTION "PUBLIC"."Ansinull" = 'On'
go
SET OPTION "PUBLIC"."Ansi_permissions" = 'On'
go
SET OPTION "PUBLIC"."Close_on_endtrans" = 'On'
go
SET OPTION "PUBLIC"."Tsql_variables" = 'Off'
go
SET OPTION "PUBLIC"."RI_Trigger_time" = 'After'
go
SET OPTION "PUBLIC"."Tsql_hex_constant" = 'On'
go
SET OPTION "PUBLIC"."Chained" = 'On'
go
SET OPTION "PUBLIC"."Nearest_century" = '50'
go
SET OPTION "PUBLIC"."Fire_triggers" = 'On'
go
SET OPTION "PUBLIC"."Background_priority" = 'Off'
go
SET OPTION "PUBLIC"."Login_mode" = 'Standard'
go
SET OPTION "PUBLIC"."Database_authentication" = ''
go
SET OPTION "PUBLIC"."Float_as_double" = 'Off'
go
SET OPTION "PUBLIC"."Default_timestamp_increment" = '1'
go
SET OPTION "PUBLIC"."Escape_character" = 'On'
go
SET OPTION "PUBLIC"."Prefetch" = 'On'
go
SET OPTION "PUBLIC"."Java_heap_size" = '1000000'
go
SET OPTION "PUBLIC"."Continue_after_raiserror" = 'On'
go
SET OPTION "PUBLIC"."Cis_option" = '0'
go
SET OPTION "PUBLIC"."Java_namespace_size" = '4000000'
go
SET OPTION "PUBLIC"."Java_page_buffer_size" = '50'
go
SET OPTION "PUBLIC"."Ansi_close_cursors_on_rollback" = 'Off'
go
SET OPTION "PUBLIC"."Max_statement_count" = '50'
go
SET OPTION "PUBLIC"."Max_cursor_count" = '50'
go
SET OPTION "PUBLIC"."Char_OEM_Translation" = 'Detect'
go
SET OPTION "PUBLIC"."Describe_Java_Format" = 'Varchar'
go
SET OPTION "PUBLIC"."Output_nulls" = ''
go
SET OPTION "PUBLIC"."Percent_as_comment" = 'On'
go
SET OPTION "PUBLIC"."Quiet" = 'Off'
go
SET OPTION "PUBLIC"."SQLConnect" = ''
go
SET OPTION "PUBLIC"."SQLStart" = ''
go
SET OPTION "PUBLIC"."Qualify_owners" = 'On'
go
SET OPTION "PUBLIC"."Quote_all_identifiers" = 'Off'
go
SET OPTION "PUBLIC"."Replication_error" = ''
go
SET OPTION "PUBLIC"."Subscribe_by_remote" = 'On'
go
SET OPTION "PUBLIC"."Verify_threshold" = '1000'
go
SET OPTION "PUBLIC"."Blob_threshold" = '256'
go
SET OPTION "PUBLIC"."Compression" = '6'
go
commit work
go


-------------------------------------------------
--   Destroy userids
-------------------------------------------------

commit work
go


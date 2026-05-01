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
GRANT CONNECT TO "dbo"
go
GRANT GROUP TO "dbo"
go
GRANT RESOURCE, DBA TO "dbo"
go
GRANT CONNECT TO "SA_DEBUG"
go
GRANT GROUP TO "SA_DEBUG"
go
GRANT CONNECT TO "min" IDENTIFIED BY ENCRYPTED '\x5A\x66\xEE\x7B\x63\xAF\x64\xBF\x9F\x56\x08\x48\x2C\xFB\x27\x49\xB3\xE1\xA2\x3D\xB9\x66\x70\x8B\x59\xF8\x0E\x75\x74\x04\xBA\x7D\x3E\x2F\x62\x58'
go
GRANT DBA TO "min"
go
GRANT CONNECT TO "minsys" IDENTIFIED BY ENCRYPTED '\x8A\x66\x38\x27\xD0\x75\x4D\xAF\x1B\x68\x63\xAF\xA5\x0F\x0F\x88\x44\xC6\xFE\xA8\xBE\x23\x15\xF1\x41\xCC\xBE\xCC\xDD\xAF\xC7\x57\xE6\xEE\xC1\x9B'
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
GRANT CONNECT TO "sm" IDENTIFIED BY ENCRYPTED '\x79\x26\x4F\x7B\x6E\xC2\x3B\x20\xC8\xAD\x2A\x09\x01\x38\x0F\x7F\x18\xC1\xBA\xBE\x81\xF2\x8B\x5F\xEA\x78\x9F\x1A\x39\x70\x16\x5D\x77\x07\xD9\xAA'
go
GRANT RESOURCE, DBA TO "sm"
go
GRANT CONNECT TO "mau" IDENTIFIED BY ENCRYPTED '\x1A\x66\xA2\xA7\xF6\x1B\x5C\x2F\x7B\x93\x27\x7D\x7D\xC2\x13\x19\x48\x09\xF3\x75\x56\xFE\x9F\xEF\x2D\x59\xCF\x92\xAF\x70\x63\x66\x0A\xA9\xEE\xD1'
go
GRANT CONNECT TO "minisoft" IDENTIFIED BY ENCRYPTED '\x09\x01\xFF\x7C\xA7\x5C\x3B\xD5\x18\xE7\x7C\xB3\xB7\xAD\x21\x85\x38\x5D\x55\xF1\xF6\x35\x5F\xBB\xF7\xDC\x9B\x1F\x9B\x65\x8E\xEF\x80\x09\x4F\x5F'
go
GRANT RESOURCE TO "minisoft"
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
GRANT MEMBERSHIP IN GROUP "min_dev" TO "minisoft"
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

CREATE TABLE "minsys"."min_const"
(
	"const_ix"      		numeric(18,0) NOT NULL,
	"const_user"    		varchar(50) NOT NULL,
	"const_name"    		varchar(50) NOT NULL,
	"const_value"   		varchar(500) NULL,
	"const_default" 		varchar(50) NULL,
	"const_remarks" 		varchar(100) NULL,
	"co_ix" 			numeric(18,0) NULL,
	PRIMARY KEY ("const_ix")
)
go
setuser "DBA" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "minsys"."min_const" TO "min_user"
go
CREATE TABLE "minsys"."min_seq"
(
	"seq_name"      		varchar(30) NOT NULL,
	"seq_value"     		numeric(18,0) NOT NULL,
	PRIMARY KEY ("seq_name")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "minsys"."min_seq" TO "min_user"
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

ALTER TABLE "min"."df_acyear" ADD UNIQUE ( "short_yr"
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_acyear" TO "min_user"
go
CREATE TABLE "min"."df_co_group"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"co_group_ix"   		numeric(18,0) NOT NULL,
	"co_group_cd"   		varchar(20) NULL,
	"co_group_title"        	varchar(100) NULL,
	"notes" 			varchar(200) NULL,
	PRIMARY KEY ("co_group_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_co_group" TO "min_user"
go
CREATE TABLE "min"."df_co"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"co_cd" 			varchar(15) NOT NULL,
	"co_title"      		varchar(100) NOT NULL,
	"address"       		varchar(200) NULL,
	"itax"  			varchar(50) NULL,
	"stax"  			varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"co_group_ix"   		numeric(18,0) NULL,
	PRIMARY KEY ("co_ix")
)
go

ALTER TABLE "min"."df_co" ADD UNIQUE ( "co_cd"
)
go

ALTER TABLE "min"."df_co" ADD UNIQUE ( "co_title"
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_co" TO "min_user"
go
CREATE TABLE "min"."ti_upgrade_log"
(
	"upgrade_id"    		varchar(50) NULL,
	"upgrade_dt_s"  		varchar(50) NULL,
	"sql_filename"  		varchar(50) NULL,
	"sql_slno"      		varchar(10) NULL,
	"sql_text"      		varchar(2000) NULL,
	"sql_code"      		varchar(10) NULL,
	"err_msg"       		varchar(2000) NULL
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."ti_upgrade_log" TO "min_user"
go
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
CREATE TABLE "min"."tr_asset_it_depr"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"it_depr_ix"    		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"tot_depr_amt"  		numeric(12,2) NULL,
	"asset_gr_type" 		varchar(3) NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("it_depr_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_asset_it_depr" TO "min_user"
go
CREATE TABLE "min"."tr_asset_it_depr_detl"
(
	"it_depr_detl_ix"       	numeric(18,0) NOT NULL,
	"it_depr_ix"    		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"row_ty"        		numeric(5,0) NULL,
	"row_desc"      		varchar(100) NULL,
	"row_fr_date"   		date NULL,
	"row_to_date"   		date NULL,
	"hp"    			varchar(50) NULL,
	"last_gen_dt"   		date NULL,
	"gen_dt"        		date NULL,
	"depr_rt"       		numeric(12,2) NULL,
	"op_value"      		numeric(12,2) NULL,
	"op_ast_no"     		numeric(5,0) NULL,
	"add_value"     		numeric(12,2) NULL,
	"add_ast_no"    		numeric(5,0) NULL,
	"sale_value"    		numeric(12,2) NULL,
	"sale_ast_no"   		numeric(5,0) NULL,
	"tot_value"     		numeric(12,2) NULL,
	"tot_ast_no"    		numeric(5,0) NULL,
	"depr_amt"      		numeric(12,2) NULL,
	"profit_loss"   		numeric(12,2) NULL,
	"clos_value"    		numeric(12,2) NULL,
	"clos_ast_no"   		numeric(5,0) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	PRIMARY KEY ("it_depr_detl_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_asset_it_depr_detl" TO "min_user"
go
CREATE TABLE "min"."tr_asset_it_depr_trn"
(
	"it_depr_trn_ix"        	numeric(18,0) NOT NULL,
	"it_depr_detl_ix"       	numeric(18,0) NULL,
	"it_depr_ix"    		numeric(18,0) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"trn_ty"        		varchar(1) NULL,
	"slno"  			numeric(5,0) NULL,
	"hp"    			varchar(50) NULL,
	"row_ty"        		numeric(5,0) NULL,
	"trn_value"     		numeric(12,2) NULL,
	"trn_dt"        		date NULL,
	PRIMARY KEY ("it_depr_trn_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_asset_it_depr_trn" TO "min_user"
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
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."menu" TO "min_user"
go
CREATE TABLE "min"."df_char"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"char_ix"       		numeric(18,0) NOT NULL,
	"char_cd"       		varchar(20) NULL,
	"char_title"    		varchar(100) NULL,
	"slno"  			numeric(5,0) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("char_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_char" TO "min_user"
go
CREATE TABLE "min"."df_doc"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"doc_ix"        		numeric(18,0) NOT NULL,
	"doc_cd"        		varchar(20) NULL,
	"doc_title"     		varchar(100) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("doc_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_doc" TO "min_user"
go
CREATE TABLE "min"."df_location"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"location_ix"   		numeric(18,0) NOT NULL,
	"location_cd"   		varchar(20) NULL,
	"location_title"        	varchar(100) NULL,
	"location_site" 		varchar(50) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("location_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_location" TO "min_user"
go
CREATE TABLE "min"."df_cost"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"cost_ix"       		numeric(18,0) NOT NULL,
	"cost_cd"       		varchar(20) NULL,
	"cost_title"    		varchar(100) NULL,
	"cost_categ"    		varchar(50) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("cost_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_cost" TO "min_user"
go
CREATE TABLE "min"."df_asset_gr"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"asset_gr_ix"   		numeric(18,0) NOT NULL,
	"asset_gr_cd"   		varchar(20) NULL,
	"asset_gr_title"        	varchar(100) NULL,
	"asset_gr_type" 		varchar(3) NULL,
	"asset_gr_categ"        	varchar(50) NULL,
	"depr_method"   		varchar(3) NULL,
	"depr_rt"       		numeric(6,2) NULL,
	"depr_basis"    		varchar(3) NULL,
	"resi_value_rt" 		numeric(6,2) NULL,
	"est_life"      		numeric(6,0) NULL,
	"multi_shift"   		varchar(3) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("asset_gr_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_gr" TO "min_user"
go
CREATE TABLE "min"."df_asset"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"asset_ix"      		numeric(18,0) NOT NULL,
	"asset_cd"      		varchar(20) NULL,
	"asset_title"   		varchar(100) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"ca_asset_gr_ix"        	numeric(18,0) NULL,
	"it_asset_gr_ix"        	numeric(18,0) NULL,
	"org_location_ix"       	numeric(18,0) NULL,
	"inv_no"        		varchar(20) NULL,
	"inv_dt"        		date NULL,
	"purch_dt"      		date NULL,
	"instal_dt"     		date NULL,
	"manufacturer"  		varchar(100) NULL,
	"supplier"      		varchar(100) NULL,
	"guarentee"     		varchar(100) NULL,
	"is_new"        		varchar(3) NULL,
	"asset_ty"      		varchar(3) NULL,
	"tot_amt"       		numeric(12,2) NULL,
	"cost_ix"       		numeric(18,0) NULL,
	"narr"  			varchar(500) NULL,
	"notes" 			varchar(500) NULL,
	"qnty"  			numeric(10,2) NULL,
	"curr"  			varchar(50) NULL,
	"curr_value"    		numeric(10,2) NULL,
	PRIMARY KEY ("asset_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset" TO "min_user"
go
CREATE TABLE "min"."df_asset_addcost"
(
	"addcost_ix"    		numeric(18,0) NOT NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"add_amt"       		numeric(12,2) NULL,
	"depr_method"   		varchar(3) NULL,
	"depr_rt"       		numeric(6,2) NULL,
	"depr_amt"      		numeric(12,2) NULL,
	"depr_basis"    		varchar(3) NULL,
	"exp_dt"        		date NULL,
	"depr_fully_yn" 		varchar(3) NULL,
	"revalue_yn"    		varchar(3) NULL,
	"resi_value_rt" 		numeric(6,2) NULL,
	"resi_value_amt"        	numeric(12,2) NULL,
	"narration"     		varchar(200) NULL,
	"multi_shift"   		varchar(3) NULL,
	"notes" 			varchar(500) NULL,
	"curr_ix"       		numeric(20,0) NULL,
	"curr_exc_rt"   		numeric(17,5) NULL,
	"curr_val"      		numeric(15,3) NULL,
	PRIMARY KEY ("addcost_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_addcost" TO "min_user"
go
CREATE TABLE "min"."df_asset_addcost_detl"
(
	"addcost_detl_ix"       	numeric(18,0) NOT NULL,
	"addcost_ix"    		numeric(18,0) NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"add_amt"       		numeric(12,2) NULL,
	"supplier"      		varchar(100) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("addcost_detl_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_addcost_detl" TO "min_user"
go
CREATE TABLE "min"."df_asset_disposal"
(
	"disposal_ix"   		numeric(18,0) NOT NULL,
	"addcost_ix"    		numeric(18,0) NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"cost_of_sale"  		numeric(12,2) NULL,
	"dep_upto_dt"   		numeric(12,2) NULL,
	"disposal_amt"  		numeric(12,2) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("disposal_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_disposal" TO "min_user"
go
CREATE TABLE "min"."df_asset_loc"
(
	"asset_loc_ix"  		numeric(18,0) NOT NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"xfer_dt"       		date NULL,
	"location_ix"   		numeric(18,0) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("asset_loc_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_loc" TO "min_user"
go
CREATE TABLE "min"."df_asset_doc"
(
	"asset_doc_ix"  		numeric(18,0) NOT NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"entry_dt"      		date NULL,
	"doc_ix"        		numeric(18,0) NULL,
	"amt"   			numeric(12,2) NULL,
	"due_dt"        		date NULL,
	"action_taken_dt"       	date NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("asset_doc_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_doc" TO "min_user"
go
CREATE TABLE "min"."df_asset_char"
(
	"asset_char_ix" 		numeric(18,0) NOT NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"char_title"    		varchar(50) NULL,
	"char_desc"     		varchar(100) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("asset_char_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_asset_char" TO "min_user"
go
CREATE TABLE "min"."tr_asset_depr"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"depr_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	"asset_gr_type" 		varchar(3) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"day_nos"       		numeric(12,2) NULL,
	"tot_depr_amt"  		numeric(12,2) NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("depr_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_asset_depr" TO "min_user"
go
CREATE TABLE "min"."tr_asset_depr_detl"
(
	"depr_detl_ix"  		numeric(18,0) NOT NULL,
	"depr_ix"       		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	"asset_ix"      		numeric(18,0) NULL,
	"addcost_ix"    		numeric(18,0) NULL,
	"disposal_ix"   		numeric(18,0) NULL,
	"location_ix"   		numeric(18,0) NULL,
	"cost_ix"       		numeric(18,0) NULL,
	"depr_method"   		varchar(3) NULL,
	"depr_basis"    		varchar(3) NULL,
	"day_nos"       		numeric(12,2) NULL,
	"last_gen_dt"   		date NULL,
	"gen_dt"        		date NULL,
	"op_wdv_amt"    		numeric(12,2) NULL,
	"depr_ba"       		numeric(12,2) NULL,
	"depr_rt"       		numeric(12,2) NULL,
	"depr_amt"      		numeric(12,2) NULL,
	"clo_wdv_amt"   		numeric(12,2) NULL,
	"revalue_yn"    		varchar(3) NULL,
	"depr_fully_yn" 		varchar(3) NULL,
	"row_type"      		varchar(3) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"n_day_nos"     		numeric(12,2) NULL,
	"n_depr_amt"    		numeric(12,2) NULL,
	"e_day_nos"     		numeric(12,2) NULL,
	"e_depr_amt"    		numeric(12,2) NULL,
	PRIMARY KEY ("depr_detl_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_asset_depr_detl" TO "min_user"
go
CREATE TABLE "min"."tr_extra_daynos"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"daynos_ix"     		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"location_ix"   		numeric(18,0) NULL,
	"ref_no"        		varchar(50) NULL,
	"ref_dt"        		date NULL,
	"day_nos"       		numeric(12,2) NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("daynos_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_extra_daynos" TO "min_user"
go
CREATE TABLE "min"."tr_extra_daynos_detl"
(
	"daynos_detl_ix"        	numeric(18,0) NOT NULL,
	"daynos_ix"     		numeric(18,0) NULL,
	"slno"  			numeric(5,0) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"location_ix"   		numeric(18,0) NULL,
	"asset_gr_ix"   		numeric(18,0) NULL,
	"day_nos"       		numeric(12,2) NULL,
	"narration"     		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	PRIMARY KEY ("daynos_detl_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_extra_daynos_detl" TO "min_user"
go
CREATE TABLE "min"."df_curr"
(
	"min_uid"       		varchar(50) NULL,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"curr_ix"       		numeric(20,0) NOT NULL,
	"curr_cd"       		varchar(12) NULL,
	"curr_title"    		varchar(12) NULL,
	"curr_exc_rt"   		numeric(6,5) NULL,
	PRIMARY KEY ("curr_ix")
)
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_curr" TO "min_user"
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


ALTER TABLE "min"."df_co"
	ADD FOREIGN KEY "co_gr_fk" ("co_group_ix") 
	REFERENCES "min"."df_co_group" ("co_group_ix")
go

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

ALTER TABLE "min"."tr_asset_it_depr"
	ADD FOREIGN KEY "dh_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_asset_it_depr"
	ADD FOREIGN KEY "dh_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_asset_it_depr_detl"
	ADD FOREIGN KEY "dd_it_depr_ix" ("it_depr_ix") 
	REFERENCES "min"."tr_asset_it_depr" ("it_depr_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_ca_asg_ix" ("ca_asset_gr_ix") 
	REFERENCES "min"."df_asset_gr" ("asset_gr_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_it_asg_ix" ("it_asset_gr_ix") 
	REFERENCES "min"."df_asset_gr" ("asset_gr_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_loc_ix" ("org_location_ix") 
	REFERENCES "min"."df_location" ("location_ix")
go

ALTER TABLE "min"."df_asset"
	ADD FOREIGN KEY "ast_cost_ix" ("cost_ix") 
	REFERENCES "min"."df_cost" ("cost_ix")
go

ALTER TABLE "min"."df_asset_addcost"
	ADD FOREIGN KEY "astac_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."df_asset_addcost_detl"
	ADD FOREIGN KEY "astac_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."df_asset_addcost_detl"
	ADD FOREIGN KEY "astac_addcost_ix" ("addcost_ix") 
	REFERENCES "min"."df_asset_addcost" ("addcost_ix")
go

ALTER TABLE "min"."df_asset_disposal"
	ADD FOREIGN KEY "astds_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."df_asset_disposal"
	ADD FOREIGN KEY "astds_addcost_ix" ("addcost_ix") 
	REFERENCES "min"."df_asset_addcost" ("addcost_ix")
go

ALTER TABLE "min"."df_asset_loc"
	ADD FOREIGN KEY "astl_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."df_asset_loc"
	ADD FOREIGN KEY "astl_location_ix" ("location_ix") 
	REFERENCES "min"."df_location" ("location_ix")
go

ALTER TABLE "min"."df_asset_doc"
	ADD FOREIGN KEY "astd_doc_ix" ("doc_ix") 
	REFERENCES "min"."df_doc" ("doc_ix")
go

ALTER TABLE "min"."df_asset_doc"
	ADD FOREIGN KEY "astd_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."df_asset_char"
	ADD FOREIGN KEY "astc_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."tr_asset_depr"
	ADD FOREIGN KEY "dh_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_asset_depr"
	ADD FOREIGN KEY "dh_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_asset_depr"
	ADD FOREIGN KEY "dh_asset_gr_ix" ("asset_gr_ix") 
	REFERENCES "min"."df_asset_gr" ("asset_gr_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_depr_ix" ("depr_ix") 
	REFERENCES "min"."tr_asset_depr" ("depr_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_asset_ix" ("asset_ix") 
	REFERENCES "min"."df_asset" ("asset_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_asset_gr_ix" ("asset_gr_ix") 
	REFERENCES "min"."df_asset_gr" ("asset_gr_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_addcost_ix" ("addcost_ix") 
	REFERENCES "min"."df_asset_addcost" ("addcost_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_disposal_ix" ("disposal_ix") 
	REFERENCES "min"."df_asset_disposal" ("disposal_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_location_ix" ("location_ix") 
	REFERENCES "min"."df_location" ("location_ix")
go

ALTER TABLE "min"."tr_asset_depr_detl"
	ADD FOREIGN KEY "dd_cost_ix" ("cost_ix") 
	REFERENCES "min"."df_cost" ("cost_ix")
go

ALTER TABLE "min"."tr_extra_daynos"
	ADD FOREIGN KEY "dnh_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_extra_daynos"
	ADD FOREIGN KEY "dnh_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_extra_daynos"
	ADD FOREIGN KEY "dnh_location_ix" ("location_ix") 
	REFERENCES "min"."df_location" ("location_ix")
go

ALTER TABLE "min"."tr_extra_daynos_detl"
	ADD FOREIGN KEY "dnd_daynos_ix" ("daynos_ix") 
	REFERENCES "min"."tr_extra_daynos" ("daynos_ix")
go

ALTER TABLE "min"."tr_extra_daynos_detl"
	ADD FOREIGN KEY "dnd_co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_extra_daynos_detl"
	ADD FOREIGN KEY "dnd_acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
go

ALTER TABLE "min"."tr_extra_daynos_detl"
	ADD FOREIGN KEY "dnd_location_ix" ("location_ix") 
	REFERENCES "min"."df_location" ("location_ix")
go

ALTER TABLE "min"."tr_extra_daynos_detl"
	ADD FOREIGN KEY "dnd_asset_gr_ix" ("asset_gr_ix") 
	REFERENCES "min"."df_asset_gr" ("asset_gr_ix")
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

GRANT CONNECT TO "DBA" IDENTIFIED BY ENCRYPTED '\xFA\x38\x2D\x50\x59\xBB\x0E\x62\x78\xC1\xE5\x8B\xFA\xDD\x00\x4B\x22\xB9\xB5\xD9\xEE\xAE\x97\x07\x35\x89\xED\x54\x00\xF4\x77\xBD\x2F\x70\xD4\xE9'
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

SET OPTION "DBA"."Statistics" = '3'
go
SET OPTION "DBA"."Date_order" = 'YMD'
go
SET OPTION "DBA"."Describe_Java_Format" = 'binary'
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
SET OPTION "PUBLIC"."Date_format" = 'YYYY-MM-DD'
go
SET OPTION "PUBLIC"."Date_order" = 'YMD'
go
SET OPTION "PUBLIC"."Isolation_level" = '0'
go
SET OPTION "PUBLIC"."Lock_rejected_rows" = 'Off'
go
SET OPTION "PUBLIC"."Login_procedure" = 'sp_login_environment'
go
SET OPTION "PUBLIC"."On_tsql_error" = 'Conditional'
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
SET OPTION "PUBLIC"."Thread_stack" = '4096'
go
SET OPTION "PUBLIC"."Thread_swaps" = '18'
go
SET OPTION "PUBLIC"."Timestamp_format" = 'YYYY-MM-DD HH:NN:SS.SSS'
go
SET OPTION "PUBLIC"."Time_format" = 'HH:NN:SS.SSS'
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
SET OPTION "PUBLIC"."SQL_flagger_error_level" = 'W'
go
SET OPTION "PUBLIC"."SQL_flagger_warning_level" = 'W'
go
SET OPTION "PUBLIC"."Ansi_blanks" = 'Off'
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
SET OPTION "PUBLIC"."Cis_rowset_size" = '50'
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
SET OPTION "PUBLIC"."Min_password_length" = '0'
go
SET OPTION "PUBLIC"."Auditing" = 'Off'
go
SET OPTION "PUBLIC"."Optimization_level" = '9'
go
SET OPTION "PUBLIC"."Extended_join_syntax" = 'On'
go
SET OPTION "PUBLIC"."Optimization_goal" = 'Response-time'
go
SET OPTION "PUBLIC"."Java_input_output" = 'Off'
go
SET OPTION "PUBLIC"."Truncate_with_auto_commit" = 'On'
go
SET OPTION "PUBLIC"."Auto_commit" = 'Off'
go
SET OPTION "PUBLIC"."Auto_refetch" = 'On'
go
SET OPTION "PUBLIC"."Bell" = 'On'
go
SET OPTION "PUBLIC"."Char_OEM_Translation" = 'Detect'
go
SET OPTION "PUBLIC"."Command_delimiter" = ';'
go
SET OPTION "PUBLIC"."Commit_on_exit" = 'On'
go
SET OPTION "PUBLIC"."Describe_Java_Format" = 'Varchar'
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
SET OPTION "PUBLIC"."Output_nulls" = ''
go
SET OPTION "PUBLIC"."Percent_as_comment" = 'On'
go
SET OPTION "PUBLIC"."Quiet" = 'Off'
go
SET OPTION "PUBLIC"."Screen_format" = 'Text'
go
SET OPTION "PUBLIC"."SQLConnect" = ''
go
SET OPTION "PUBLIC"."SQLStart" = ''
go
SET OPTION "PUBLIC"."Statistics" = '3'
go
SET OPTION "PUBLIC"."Truncation_length" = '30'
go
SET OPTION "PUBLIC"."Verify_all_columns" = 'Off'
go
SET OPTION "PUBLIC"."Delete_old_logs" = 'Off'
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
SET OPTION "PUBLIC"."External_remote_options" = 'Off'
go
SET OPTION "PUBLIC"."Save_remote_passwords" = 'On'
go
commit work
go


-------------------------------------------------
--   Destroy userids
-------------------------------------------------

commit work
go


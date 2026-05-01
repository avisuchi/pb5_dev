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
;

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
;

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
	"cust_type"			varchar(10) NULL,
        "suppl_type"                    varchar(10) NULL,  
	PRIMARY KEY ("ac_ix")
)
;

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
;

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
	"cost_ix"       		numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
)
;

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
;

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
;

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
;

CREATE UNIQUE INDEX "acsl_gr_cd" ON "min"."df_acsl_gr"
(
	"acsl_gr_cd" ASC
)
;

CREATE UNIQUE INDEX "acsl_gr_title" ON "min"."df_acsl_gr"
(
	"acsl_gr_title" ASC
)
;

CREATE UNIQUE INDEX "df_cost unique (cost_cd)" ON "min"."df_cost"
(
	"cost_cd" ASC
)
;

CREATE UNIQUE INDEX "df_cost unique (cost_title)" ON "min"."df_cost"
(
	"cost_title" ASC
)
;

ALTER TABLE "min"."df_ac"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."df_ac"
	ADD FOREIGN KEY "acsl_group_ix" ("acsl_gr_ix") 
	REFERENCES "min"."df_acsl_gr" ("acsl_gr_ix")
;

CREATE UNIQUE INDEX "ac_cd" ON "min"."df_ac"
(
	"ac_cd" ASC
)
;

CREATE UNIQUE INDEX "ac_title" ON "min"."df_ac"
(
	"ac_title" ASC
)
;

CREATE UNIQUE INDEX "df_pb unique (pb_cd)" ON "min"."df_pb"
(
	"pb_cd" ASC
)
;

CREATE UNIQUE INDEX "df_pb unique (pb_title)" ON "min"."df_pb"
(
	"pb_title" ASC
)
;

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
	ADD FOREIGN KEY "cost_centre_ix" ("cost_ix") 
	REFERENCES "min"."df_cost" ("cost_ix")
;

CREATE UNIQUE INDEX "df_godown unique (godown_cd)" ON "min"."df_godown"
(
	"godown_cd" ASC
)
;

CREATE UNIQUE INDEX "df_godown unique (godown_title)" ON "min"."df_godown"
(
	"godown_title" ASC
)
;

ALTER TABLE "min"."ti_itld"
	ADD FOREIGN KEY "co" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."ti_itld"
	ADD FOREIGN KEY "item" ("item_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix")
;

ALTER TABLE "min"."df_fa_post"
	ADD FOREIGN KEY "df_ac" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_fa_post"
	ADD FOREIGN KEY "df_pb" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
;

CREATE UNIQUE INDEX "df_fa_post unique (module_id,post_id)" ON "min"."df_fa_post"
(
	"module_id" ASC,
	"post_id" ASC
)
;

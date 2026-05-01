

CREATE TABLE "min"."df_ac"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"ac_cd" 			varchar(15) NULL,
	"ac_title"      		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"notes" 			varchar(500) NULL,
	"ac_type"       		char(10) NULL,
	"cost_cent_cd"  		varchar(15) NULL,
	"category"      		varchar(15) NULL,
	"mill_gl_cd"    		varchar(15) NULL,
	"mill_sl_cd"    		varchar(15) NULL,
	"sl_req"        		varchar(15) NULL,
	PRIMARY KEY ("ac_ix")
)
go

GRANT ALL ON "min"."df_ac" TO "min_user"

go
CREATE TABLE "min"."df_pb"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"pb_cd" 			varchar(15) NOT NULL,
	"pb_title"      		varchar(50) NOT NULL,
	"pb_type"       		varchar(10) NOT NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"notes" 			varchar(500) NULL,
	"xf_flg"        		varchar(10) NULL,
	PRIMARY KEY ("pb_ix")
)
go

ALTER TABLE "min"."df_pb" ADD UNIQUE ( "pb_cd"
)
go

GRANT ALL ON "min"."df_pb" TO "min_user"
go

CREATE TABLE "min"."df_party"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"party_ix"      		numeric(18,0) NOT NULL,
	"party_cd"      		varchar(15) NULL,
	"party_title"   		varchar(50) NULL,
	"address"       		varchar(100) NULL,
	PRIMARY KEY ("party_ix")
)
go

GRANT ALL ON "min"."df_party" TO "min_user"
go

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
go

GRANT ALL ON "min"."tr_fa" TO "min_user"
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
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	"party_ix"      		numeric(18,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
)
go

GRANT ALL ON "min"."tr_fa_detl" TO "min_user"
go

commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------


CREATE UNIQUE INDEX "ac_cd" ON "min"."df_ac"
(
	"ac_cd" ASC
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
	ADD FOREIGN KEY "account_head_ix" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "fa_master_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa" ("fa_ix")
go

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "party_ix" ("party_ix") 
	REFERENCES "min"."df_party" ("party_ix")
go
commit work
go





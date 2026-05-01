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
--   Create tables
-------------------------------------------------

CREATE GLOBAL TEMPORARY TABLE "min"."tmp_item_issue"
(
	"session_id"    		numeric(18,0) NULL,
	"tr_type"       		varchar(10) NULL,
	"docno" 			varchar(50) NULL,
	"docdt" 			date NULL,
	"vehicle_no"    		varchar(50) NULL,
	"item_cd"       		varchar(50) NULL,
	"item_title"    		varchar(50) NULL,
	"vehicle_ix"    		numeric(18,0) NULL,
	"item_ix"       		numeric(18,0) NULL,
	"kms"   			numeric(18,2) NULL,
	"repair_kms"    		numeric(18,2) NULL
)
go
setuser "DBA" 
go
setuser "mindba" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tmp_item_issue" TO "min_user"
go
setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------


CREATE INDEX "vh_item" ON "min"."tmp_item_issue"
(
	"vehicle_ix" ASC,
	"item_ix" ASC
)
go

CREATE INDEX "vh_item_doc_dt" ON "min"."tmp_item_issue"
(
	"vehicle_ix" ASC,
	"item_ix" ASC,
	"docdt" ASC
)
go
commit work
go


-------------------------------------------------
--   Create triggers
-------------------------------------------------

commit work
go


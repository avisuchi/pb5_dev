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
setuser "DBA" 
go
setuser "min" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_party" TO "min_user"
go
setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------

commit work
go


-------------------------------------------------
--   Create triggers
-------------------------------------------------

commit work
go


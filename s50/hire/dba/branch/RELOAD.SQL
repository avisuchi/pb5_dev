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
--   Drop tables
-------------------------------------------------

DROP TABLE "min"."menu"	
go
commit work
go

-------------------------------------------------
--   Create tables
-------------------------------------------------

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
commit work
go


-------------------------------------------------
--   Reload data
-------------------------------------------------

INPUT INTO "min"."menu"
	FROM 'C:\\HIRE\\206.dat'
	FORMAT ASCII
	BY ORDER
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


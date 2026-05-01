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
--   Reload data
-------------------------------------------------

INPUT INTO "minsys"."min_const"
	FROM 'F:\\PB5_DEV\\S50\\HIRE\\DBA\\207.dat'
	FORMAT ASCII
	BY ORDER
go

commit work
go


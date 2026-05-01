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

LOAD TABLE "min"."df_acgroup"
	FROM 'C:\\TEMP\\200.dat'
	FORMAT 'ASCII'
	QUOTES ON ESCAPES ON STRIP OFF
	CHECK CONSTRAINTS OFF
	DELIMITED BY ','
go
LOAD TABLE "min"."df_acgroup_exp"
	FROM 'C:\\TEMP\\201.dat'
	FORMAT 'ASCII'
	QUOTES ON ESCAPES ON STRIP OFF
	CHECK CONSTRAINTS OFF
	DELIMITED BY ','
go
commit work
go


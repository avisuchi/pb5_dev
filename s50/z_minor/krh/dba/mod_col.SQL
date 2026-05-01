//// Columns To Be Modified
//// ======================


////	09th january 2003

alter table	min.df_ac		modify	ac_title			varchar(100)	;
alter table	min.df_emp		modify	emp_title		varchar(100)	;
alter table	min.df_city		modify	city_title		varchar(100)	;
alter table	min.df_party	modify	party_title		varchar(100)	;

alter table	min.tr_req		modify	party_title		varchar(100)	;
alter table	min.tr_chq		modify	party_title		varchar(100)	;


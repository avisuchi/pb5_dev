create table df_min_report
(
	report_ix		number(18,0)	not null constraint df_min_report_PK primary key,
   report_id		varchar2(50)   not null constraint df_min_report_U1 unique,
	project			varchar2(50),
   report_title	varchar2(100),
	window			varchar2(50),
	programmer		char(4),
	notes				varchar2(200)
);	

grant all on df_min_report to min_user;	
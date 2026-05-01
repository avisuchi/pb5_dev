//alter table min.df_ac add
//(  limit_amt			numeric(12,2),
//	cr_days				numeric(5,0)
//)
//;
//
//drop table min.r$_debtors_analysis 
//;
//create table min.r$_debtors_analysis 
//(	session_id			numeric(12,0),
//	co_ix					numeric(12,0),
//	co_cd					varchar(20),
//	group_no				numeric(2),
//	group_tot_title	varchar(50),
//	group_title			varchar(50),
//	row_no				numeric(2),
//	row_title			varchar(50),
//	amt					numeric(12,2), 
//	ref_no				varchar(200),
//	ref_amt				numeric(12,2)	
//)
//;
//grant all on min.r$_debtors_analysis to min_user
//;
//
//drop table min.r$_sales_debtors_analysis 
//;
//create table min.r$_sales_debtors_analysis 
//(	session_id			numeric(12,0),
//	co_ix					numeric(12,0),
//	row_type				numeric(2,0),
//	start_date			date,
//	stop_date			date,
//	outst_amt			numeric(12,2),
//	clos_stk_amt		numeric(12,2),
//	sales_amt			numeric(12,2),
//	sales_ret_amt		numeric(12,2),
//	sales_cp				numeric(12,2),
//	sales_ret_cp  		numeric(12,2)
//)
//;
//grant all on min.r$_sales_debtors_analysis to min_user
//;
//CREATE TABLE MIN."DF_DEPT"
//       ("MIN_UID" varchar(50) DEFAULT current user,
//       "MIN_UDT" 	DATE 			DEFAULT current date,
//       "MIN_MID" VARCHAR(50),
//       "MIN_STAT" VARCHAR(50),
//       "DEPT_IX" NUMERic(18,0) NOT NULL primary key,
//       "DEPT_CD" VARCHAR(15) unique,
//       "DEPT_TITLE" VARCHAR(50)); 
//
//grant all on min.df_dept to min_user;



alter table min.tr_fa_detl add(dept_ix	numeric(18,0) 
										 references min.df_dept( dept_ix ));

create table min.df_pbgroup
( min_uid   		varchar(50)   default current user,
  min_udt   		date          DEFAULT current date,
  min_mid   		varchar(50),
  min_stat  		varchar(50),
  pbgroup_ix		numeric(18,0)  primary key,
  pbgroup_title	varchar(50),
  incl_all  		char(1),
  notes				varchar(50)
)
;
grant all on min.df_pbgroup to min_user
;
create table min.df_pbgr
( pbgr_ix			numeric(18,0)  primary key,
  pbgroup_ix		numeric(18,0) not null 					
						references min.df_pbgroup( pbgroup_ix ),
  slno				numeric(5,0),	
  pb_ix				numeric(18,0) not null 
						references min.df_pb( pb_ix )
)
;
grant all on min.df_pbgr to min_user
;
create index df_pbgr_I1 on min.df_pbgr( pbgroup_ix )
;

create table min.df_deptgroup
( min_uid   		varchar(50)   default current user,
  min_udt   		date          DEFAULT current date,
  min_mid   		varchar(50),
  min_stat  		varchar(50),
  deptgroup_ix		numeric(18,0)  primary key,
  deptgroup_title	varchar(50),
  incl_all  		char(1),
  notes				varchar(50)
)
;
grant all on min.df_deptgroup to min_user
;
create table min.df_deptgr
( deptgr_ix			numeric(18,0) primary key,
  deptgroup_ix		numeric(18,0) not null
						references min.df_deptgroup( deptgroup_ix ),
  slno				numeric(5,0),	
  dept_ix			numeric(18,0) not null 
						references min.df_dept( dept_ix )
)
;
grant all on min.df_deptgr to min_user
;
create index df_deptgr_I1 on min.df_deptgr( deptgroup_ix )
;


create table min.df_pb_dept
( min_uid   		varchar(50)   default current user,
  min_udt   		date          DEFAULT current date,
  min_mid   		varchar(50),
  min_stat  		varchar(50),
  pb_dept_ix		numeric(18,0) primary key,
  pb_ix				numeric(18,0) not null 
						references min.df_pb( pb_ix ),
  dept_ix			numeric(18,0) not null 
						references min.df_dept( dept_ix ),
  notes				varchar(250)
)
;
grant all on min.df_pb_dept to min_user
;
create unique index df_pb_dept_I1 on min.df_pb_dept( pb_ix )
;
create index df_pb_dept_I2 on min.df_pb_dept( dept_ix )
;



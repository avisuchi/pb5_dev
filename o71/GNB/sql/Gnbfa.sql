alter table min.tr_fa add (
	log_id 		number(12,0));

create index tr_fa_i1 on min.tr_fa(fa_date)
;

create index tr_fa_detl_i3 on tr_fa_detl( adj_id )
;

create unique index tr_fa_detl_i4 on min.tr_fa_detl(orig_adj_id)
;

alter table df_ac add
(  limit_amt			number(12,2),
	cr_days				number(5,0)
)
;

CREATE TABLE min.df_acsl_gr
        (min_uid    number        default UID,   
  			min_udt    date          default SYSDATE,
  			min_mid    varchar2(50),
  			min_stat   varchar2(50),
       acsl_gr_ix number (18,0) constraint df_acsl_gr_PK primary key,
       acsl_gr_cd varchar2(15) ,
       acsl_gr_title varchar2(50) NOT NULL,
       acsl_gr_type varchar2(10) ,
       print_pos number(10,4) ,
       notes varchar2(500)  );
 
CREATE UNIQUE INDEX acsl_gr_cd
        ON min.df_acsl_gr
        (acsl_gr_cd );
 
CREATE UNIQUE INDEX acsl_gr_title
        ON min.df_acsl_gr
        (acsl_gr_title );

GRANT ALL ON MIN.DF_ACSL_GR TO MIN_USER;


ALTER TABLE MIN."DF_AC"
       ADD ("ACSL_GR_IX" NUMBER(18,0) constraint df_ac_acsl_f1 
				references min.df_acsl_gr( acsl_gr_ix ));

drop table min.r$_debtors_analysis 
;
create table min.r$_debtors_analysis 
(	session_id			number(12,0),
	co_ix					number(12,0),
	co_cd					varchar2(20),
	group_no				number(2),
	group_tot_title	varchar2(50),
	group_title			varchar2(50),
	row_no				number(2),
	row_title			varchar2(50),
	amt					number(12,2) 
	ref_no				varchar(200),
	ref_amt				number(12,2)	
)
;
grant all on min.r$_debtors_analysis to min_user
;

drop table min.r$_sales_debtors_analysis 
;
create table min.r$_sales_debtors_analysis 
(	session_id			number(12,0),
	co_ix					number(12,0),
	row_type				number(2,0),
	start_date			date,
	stop_date			date,
	outst_amt			number(12,2),
	clos_stk_amt		number(12,2),
	sales_amt			number(12,2),
	sales_ret_amt		number(12,2),
	sales_cp				number(12,2),
	sales_ret_cp  		number(12,2)
)
;
grant all on min.r$_sales_debtors_analysis to min_user
;
 

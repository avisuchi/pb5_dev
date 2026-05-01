//drop table xt_chg_log
//;
create table xt_chg_log
( this_chg_ix   number(18,0),
  table_name    varchar2(50),
  entry_ix      number(18,0),
  change_type   varchar2(15),
  orig_entry_ix number(18,0),
  orig_site_ix  number(18,0)
)
;
create index xt_chg_log_I1 on xt_chg_log( entry_ix )
; 
create index xt_chg_log_I2 on xt_chg_log( table_name )
; 
grant all on xt_chg_log to min_user
;

//drop table xd_xfer_tab
//;
create table xd_xfer_tab
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  site_ix    number(18,0)  constraint xd_xfer_tab_F1 references
                            df_site( site_ix ),
  xfer_table  varchar2(50)  not null
                           constraint xd_xfer_table_UC
                           check( xfer_table = upper( xfer_table )),
  xfer_type  varchar2(15),
  notes      varchar2(500),
    constraint xd_xfer_tab_pk primary key( site_ix, xfer_table )
)
;
grant all on xd_xfer_tab to min_user
;
//drop table xt_xfer_ix
//;
create table xt_xfer_ix
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  site_ix    number(18,0)  constraint xt_xfer_ix_pk primary key
                           constraint xt_xfer_ix_F1 references
                            df_site( site_ix ),
  seq_currval number(18,0)
)
;
grant all on xt_xfer_ix to min_user
;
//drop table xt_recv_ix
//;
create table xt_recv_ix
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  site_ix    number(18,0)  constraint xt_recv_ix_pk primary key
                           constraint xt_recv_ix_F1 references
                            df_site( site_ix ),
  seq_currval number(18,0)
)
;
grant all on xt_recv_ix to min_user
;
//drop table xt_xfer_log
//;
create table xt_xfer_log
( min_udt    date          DEFAULT sysdate,
  msg_mid    varchar(15),
  msg_type   varchar2(15),
  err_msg    varchar2(2000)
)
;
grant all on xt_xfer_log to min_user
;
//drop table xt_failed_sql_log
//;
create table xt_failed_sql_log
( min_udt       date default sysdate,
  this_chg_ix   number(18,0) primary key,
  table_name    varchar2(50),
  entry_ix      number(18,0),
  change_type   varchar2(15),
  orig_entry_ix number(18,0),
  orig_site_ix  number(18,0),
  err_sql       long,
  err_msg       varchar2(2000)
)
;
grant all on xt_failed_sql_log to min_user
;

//drop table min.xt_recv_session
//;
create table min.xt_recv_session
(	min_mid				varchar2(50),
	our_session_id		numeric(10,0),
	db_session_id		numeric(18,0),
	orig_entry_ix		numeric(12,0),
	orig_site_ix		numeric(12,0),
	table_name			varchar2(50),
	packet_id			numeric(12,0),
	seq_lastval			numeric(12,0),
	seq_currval			numeric(12,0),
	sql_cnt				numeric(9,0),
	proc_cnt				numeric(9,0)
)
;
	
grant all on min.xt_recv_session to min_user
;

//drop table min.tmp_recv
//;
create table min.tmp_recv
(	session_id 			numeric(10,0),
	table_name			varchar2(50),
	file_pos				numeric(12,0)
)
;
grant all on min.tmp_recv to min_user
;


//drop table min.tmp_table_ord
//;
create table min.tmp_table_ord
(	session_id			numeric(10,0), 
	row_type				numeric(4,0),
	level_no				numeric(4,0),
	table_name			varchar2(50),
	constraint_name	varchar2(50),
	column_name			varchar2(50),
	p_table_name		varchar2(50),
	p_constraint_name	varchar2(50),
	p_column_name		varchar2(50)
)
;
grant all on min.tmp_table_ord to min_user
;

create index tmp_table_ord_i1 on min.tmp_table_ord( table_name )
; 
create index tmp_table_ord_i2 on min.tmp_table_ord( p_table_name )
; 
create index tmp_table_ord_i3 on min.tmp_table_ord( constraint_name )
; 
create index tmp_table_ord_i4 on min.tmp_table_ord( p_constraint_name )
; 



	  
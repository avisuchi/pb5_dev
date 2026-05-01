-- done at all GNB sites

-- note: triggers are to be created again

alter table min.min_const modify const_value varchar2(2000);

ALTER TABLE "MIN"."MENU" DROP CONSTRAINT MENU_F1 CASCADE;

ALTER TABLE "MIN"."DF_ACGR" DROP CONSTRAINT DF_ACGR_F1 CASCADE;

ALTER TABLE "MIN"."DF_ITGROUP" DROP CONSTRAINT DF_ITGROUP_F1 CASCADE;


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

create table min.tmp_recv
(	session_id 			numeric(10,0),
	table_name			varchar2(50),
	file_pos				numeric(12,0)
)
;
grant all on min.tmp_recv to min_user
;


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


create or replace 
function f_get_entry_orig( 	an_orig_site_ix out number, 
										an_orig_entry_ix out number
								)
	return number
is
	n_db_session_id 	number(18,0);
	n_orig_site_ix		number(18,0);
	n_orig_entry_ix	number(18,0);
begin

	an_orig_site_ix := null;
	an_orig_entry_ix := null;

	select userenv('sessionid') into n_db_session_id
		from dual;

	n_orig_site_ix := null;
	n_orig_entry_ix := null;

	select max(orig_site_ix), max(orig_entry_ix) 
		into n_orig_site_ix, n_orig_entry_ix
		from "MIN"."XT_RECV_SESSION" 
		where db_session_id = n_db_session_id;

	an_orig_entry_ix := n_orig_entry_ix;
	an_orig_site_ix := n_orig_site_ix;
	return 1;
	
exception
when others then
	
	return -1;
end;
/
grant execute on f_get_entry_orig to public
/

select userenv('sessionid') from dual
/

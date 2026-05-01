
create table col_chk ( user_name varchar(50), table_name varchar(50), column_name varchar(50) );

insert into col_chk ( user_name, table_name, column_name )
select u.user_name, t.table_name, c.column_name
 from sys.syscolumn c, sys.systable t, sys.sysuserperm u
        where t.table_id = c.table_id
          and t.table_type = 'BASE'
          and t.creator = u.user_id
          and lower(u.user_name) like 'min%'
	  order by 1, 2, 3;

commit ;

create index motif_col_i on motif_col ( column_name );
create index motif_tab_i on motif_col ( table_name );

create table col_match ( user_name varchar(50), table_name varchar(50), col_list varchar(2000) );

insert into col_match ( user_name, table_name, col_list )
select m.user_name, m.table_name, list( m.column_name )
 from motif_col m, col_chk p
	where m.column_name = p.column_name
	     and m.table_name = p.table_name
	     and m.user_name = p.user_name
	group by  m.user_name, m.table_name;

commit ;


select p.table_name, p.column_name
	from col_chk p, col_match x
	where p.table_name = x.table_name
	  and p.user_name = x.user_name
	  and locate( x.col_list, p.column_name ) = 0;
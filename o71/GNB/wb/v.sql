//drop table min.tmp_recv
//;
create table min.tmp_recv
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

create index tmp_recv_i1 on min.tmp_recv( table_name )
; 
create index tmp_recv_i2 on min.tmp_recv( p_table_name )
; 
create index tmp_recv_i3 on min.tmp_recv( constraint_name )
; 
create index tmp_recv_i4 on min.tmp_recv( p_constraint_name )
; 


insert into min.tmp_recv 
(	session_id,
	row_type,
	constraint_name,
	p_constraint_name
)
select 
	0,
	1,
	constraint_name,
	r_constraint_name
from all_constraints
	where constraint_type = 'R'
	  and owner = 'MIN';

insert into min.tmp_recv 
(	session_id,
	row_type,
	table_name,
	constraint_name,
	column_name
)
select 
	0,
	2,
	table_name,
	constraint_name,
	column_name
from 	all_cons_columns
where owner = 'MIN';


insert into min.tmp_recv
(	session_id			,
	row_type				,
	table_name			,
	constraint_name	,
	column_name			,
	p_table_name		,
	p_constraint_name	,
	p_column_name		
)
select 	0,
			3,
			c1.table_name 	as child_table,
			c1.constraint_name as child_constraint,
			c1.column_name as child_column,
			c2.table_name  as parent_table,
			c2.constraint_name as parent_constraint,
			c2.column_name as parent_column
	from 	min.tmp_recv  r1,
		  	min.tmp_recv  c1, 
			min.tmp_recv  c2
	where r1.session_id = 0
	  and c1.session_id = 0
	  and c2.session_id = 0
	  and r1.row_type = 1
	  and c1.row_type = 2
	  and c2.row_type = 2
	  and r1.constraint_name = c1.constraint_name
	  and r1.p_constraint_name = c2.constraint_name;


commit ;

select * from min.tmp_recv
	where row_type = 3;
select * from min.tmp_recv
	where row_type = 1;
select * from min.tmp_recv
	where row_type = 2;
	  
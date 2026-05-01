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
			4,
			c1.table_name 	as child_table,
			c1.constraint_name as child_constraint,
			c1.column_name as child_column,
			c2.table_name  as parent_table,
			c2.constraint_name as parent_constraint,
			c2.column_name as parent_column
	from 	all_constraints  r1,
		  	all_cons_columns c1, 
			all_cons_columns c2
	where r1.constraint_name = c1.constraint_name
	  and r1.r_constraint_name = c2.constraint_name
	  and r1.constraint_type = 'R'
	  and r1.owner = 'MIN'
	  and c1.owner = 'MIN'
	  and c2.owner = 'MIN';

commit ;

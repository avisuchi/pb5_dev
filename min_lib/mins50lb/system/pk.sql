// all primary keys

select t.table_name, c.column_id, column_name, t.table_type, c.pkey
	 		from sys.syscolumn c,
				sys.systable t,
				sys.sysuserperm u
			where c.table_id = t.table_id
			and t.creator = u.user_id
			and lower(u.user_name) like 'min%'
			and c.pkey = 'Y';
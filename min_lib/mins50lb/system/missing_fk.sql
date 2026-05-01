// missing foreign keys

// n.b. potkeys = potential foreign keys (column_name matches a primary key)
//      fkey = existing foreign keys


	select potkeys.foreign_t,
			 potkeys.primary_t,
			 potkeys.column_name,
			 fkey.foreign_t,
			 fkey.primary_t

	from
			(select 
				t.table_name as foreign_t, 
				pkcol.table_name as primary_t,
				c.column_name

				 from sys.syscolumn c,
					sys.systable t,
					sys.sysuserperm u,

					(select tp.table_name, cp.column_name
			 		from sys.syscolumn cp,
						sys.systable tp,
						sys.sysuserperm up
					where cp.table_id = tp.table_id
					and tp.creator = up.user_id
					and lower(up.user_name) like 'min%'
					and cp.pkey = 'Y') pkcol,
				where c.table_id = t.table_id
				and t.creator = u.user_id
				and lower(u.user_name) like 'min%'
		   	and t.table_type = 'BASE'
	   		and c.column_name = pkcol.column_name
			   and t.table_name <> pkcol.table_name) potkeys
  
	left outer join (select
			p.table_name as primary_t,
			t.table_name as foreign_t
			from 	sys.sysforeignkey f, 
				sys.systable t, 
				sys.systable p,
				sys.sysuserperms u
			where f.foreign_table_id = t.table_id
			and f.primary_table_id = p.table_id
			and p.creator = u.user_id
			and lower(u.user_name) like 'min%') fkey

	on potkeys.primary_t = fkey.primary_t and potkeys.foreign_t = fkey.foreign_t,

	(select t.table_name
	 		from sys.syscolumn c,
				sys.systable t,
				sys.sysuserperm u
			where c.table_id = t.table_id
			and t.creator = u.user_id
			and lower(u.user_name) like 'min%'
			and c.pkey = 'Y') pkey

  where fkey.foreign_t is null
    and potkeys.foreign_t = pkey.table_name
   
		order by 1,2;

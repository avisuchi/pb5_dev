create table min.y_pkey_not_found
( 	table_name varchar(50), 
	user_name varchar(50)
);

insert into min.y_pkey_not_found
select t.table_name, u.user_name
	 from sys.syscolumn c,
		sys.systable t,
		sys.sysuserperm u
	where c.table_id = t.table_id
	and t.creator = u.user_id
	and lower(u.user_name) like 'min%'
	and t.table_type = 'BASE'
  group by table_name, u.user_name
	having max( c.pkey )  = 'N';

commit ;


// the sql below shows all primary key - foreign key links

select
p.table_name as primary_t,
t.table_name as foreign_t
from 	sys.sysforeignkey f, 
	sys.systable t, 
	sys.systable p,
	sys.sysuserperms u
where f.foreign_table_id = t.table_id
and f.primary_table_id = p.table_id
and p.creator = u.user_id
and lower(u.user_name) like 'min%'
order by 1, 2;


create table min.y_fkey_found
( 	table_name varchar(50), 
	count numeric(5,0)
);
insert into min.y_fkey_found
select
t.table_name as foreign_key_in,
count(*)
from 	sys.sysforeignkey f, 
	sys.systable t, 
	sys.systable p,
	sys.sysuserperms u
where f.foreign_table_id = t.table_id
and f.primary_table_id = p.table_id
and p.creator = u.user_id
and lower(u.user_name) like 'min%'
group by t.table_name
order by 1, 2;


commit ;
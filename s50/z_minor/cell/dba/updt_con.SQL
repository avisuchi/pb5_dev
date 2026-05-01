update	minsys.min_const	
set		const_value = '2002/08/15'	
where		(trim(lower(const_name)) = 'const_dt')		;

commit ;
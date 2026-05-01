insert into	minsys.min_const	
( const_ix, const_user, const_name, const_value )	
values ( 1, 'minsys', 'this_site', '1' )	;

commit ;


insert into	minsys.min_seq	
( seq_name, seq_value )	
values ( 'site_seq', 100000001 )	;

commit ;

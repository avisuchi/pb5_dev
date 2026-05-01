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

drop function min.f_latest_mcust_ix;

create  function min.f_latest_mcust_ix(			
							p_link_mcust_ix 	numeric
							)
 returns numeric(12,0)
begin
	declare r_mcust_ix numeric(12,0);

	select max( mcust_ix )
	  into r_mcust_ix
	  from min.tr_mcust a
	 where a.link_mcust_ix = p_link_mcust_ix 
	   and a.visit_date = ( select 	max( visit_date )
										from 	min.tr_mcust b
										where b.link_mcust_ix = p_link_mcust_ix );

   return (r_mcust_ix);		
exception 
  when OTHERS
	then 
	return null; 
end;

grant execute on min.f_latest_mcust_ix to public
;


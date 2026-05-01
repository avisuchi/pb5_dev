//drop function min.f_get_itld_value_any;
//
//create  function 
//min.f_get_itld_value_any(			
//			p_itld_ix numeric)
// returns numeric(14,2)
//begin
//	declare r_itld_value numeric(14,2);
//
//	select isnull( a.value,0) 
//	  into r_itld_value		
//	  from "MIN"."TI_ITLD" a
//	 where a.itld_ix = p_itld_ix;	
//
//   return (r_itld_value);		
//exception 
//  when OTHERS
//	then 
//	set r_itld_value = 0;
//	return (r_itld_value);
//end;
//
//grant execute on min.f_get_itld_value_any to public
//;

drop function min.f_get_itld_stk_qnty;

create  function 
min.f_get_itld_stk_qnty(			
			p_item_ix 	numeric,
			p_co_ix 		numeric,
			p_godown_ix numeric,
			p_ason_dt 	date)
 returns numeric(14,2)
begin
	declare r_stk_qnty numeric(14,2);

	select  sum(a.qnty) 
	  into r_stk_qnty		
	  from "MIN"."TI_ITLD" a
	 where a.item_ix = p_item_ix
		and (a.co_ix = p_co_ix or p_co_ix is null)
		and (a.godown_ix = p_godown_ix or p_godown_ix is null)
		and (a.itld_dt <= p_ason_dt or p_ason_dt is null);	

   return (r_stk_qnty);		
exception 
  when OTHERS
	then 
	set r_stk_qnty = 0;
	return (r_stk_qnty);
end;

grant execute on min.f_get_itld_stk_qnty to public
;


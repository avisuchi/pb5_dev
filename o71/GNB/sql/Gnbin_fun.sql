create or replace function 
f_get_itld_value_any(
			p_method in "MIN"."TI_ITLD_VALUE"."METHOD"%TYPE, 
			p_itld_ix in "MIN"."TI_ITLD"."ITLD_IX"%TYPE)
 return "MIN"."TI_ITLD"."VALUE"%TYPE 
is 
 r_itld_value "MIN"."TI_ITLD"."VALUE"%TYPE;
begin

	select(nvl(decode(nvl(a.ref_itld_ix,0)+a.qnty/abs(decode(a.qnty,0,1,a.qnty)),1,a.value,
						decode(p_method,'W',a.inv_value,'F',a.fifo_value,'L',a.lifo_value,a.inv_value)),0)) 
	  into r_itld_value		
	  from "MIN"."TI_ITLD" a
	 where a.itld_ix = p_itld_ix;	

   return (r_itld_value);		
exception 
  when OTHERS
	then 
	r_itld_value := 0;
	return (r_itld_value);
end;
/
grant execute on f_get_itld_value_any to public
/

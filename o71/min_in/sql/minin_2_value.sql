-- This SQL will not execute in PB DB Administration (due to misinterpretation of ';')
-- You may use SQL Worksheet

create or replace function 
f_get_itld_value(
			p_method in "MIN"."TI_ITLD_VALUE"."METHOD"%TYPE, 
			p_itld_ix in "MIN"."TI_ITLD"."ITLD_IX"%TYPE,
			p_ref_itld_ix in "MIN"."TI_ITLD"."REF_ITLD_IX"%TYPE,
			p_itld_qnty in "MIN"."TI_ITLD"."QNTY"%TYPE,
			p_itld_value in "MIN"."TI_ITLD"."VALUE"%TYPE)
 return "MIN"."TI_ITLD"."VALUE"%TYPE 
is 
 r_itld_value "MIN"."TI_ITLD"."VALUE"%TYPE;
begin
	if (p_itld_qnty < 0) or (p_ref_itld_ix is not null and p_ref_itld_ix <> 0)
		then
		select sum(value)
		  into r_itld_value
		  from "MIN"."TI_ITLD_VALUE" 
		 where itld_ix = p_itld_ix
			and method = p_method;
	else
		r_itld_value := p_itld_value;
	end if;

	r_itld_value := nvl(r_itld_value, 0);
   return (r_itld_value);		
exception 
  when OTHERS
	then 
	r_itld_value := 0;
	return (r_itld_value);
end;
/
grant execute on f_get_itld_value to public
/
create or replace function 
f_get_itld_value_any(
			p_method in "MIN"."TI_ITLD_VALUE"."METHOD"%TYPE, 
			p_itld_ix in "MIN"."TI_ITLD"."ITLD_IX"%TYPE)
 return "MIN"."TI_ITLD"."VALUE"%TYPE 
is 
 r_ref_itld_ix "MIN"."TI_ITLD"."REF_ITLD_IX"%TYPE;
 r_itld_qnty "MIN"."TI_ITLD"."QNTY"%TYPE;
 r_itld_value "MIN"."TI_ITLD"."VALUE"%TYPE;
begin
	select ref_itld_ix, qnty, value 
	  into r_ref_itld_ix, r_itld_qnty, r_itld_value
	  from "MIN"."TI_ITLD"
	 where itld_ix = p_itld_ix;	

	if r_itld_qnty is not null 
		then
		if (r_itld_qnty < 0) or (r_ref_itld_ix is not null and r_ref_itld_ix <> 0)
			then
			select sum(value)
		  		into r_itld_value
			  from "MIN"."TI_ITLD_VALUE" 
			 where itld_ix = p_itld_ix
				and method = p_method;
		end if;
	end if;

	r_itld_value := nvl(r_itld_value, 0);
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

-- use SQL worksheet

create or replace function 
f_gnb_ind_valid_upto_dt( 
			p_ind_dt in date,
			p_ind_valid_upto_dt in date,
  			p_ind_type in "MIN"."TR_GNB_SPPU_IND"."IND_TYPE"%TYPE,
			p_schd_no in "MIN"."TR_GNB_SPPU_IND_DETL"."SCHD_NO"%TYPE)
 return date 
is 
 v_valid_upto_dt date;
 p_schd_valid_upto_dt date;
 p_schd_valid_days "MIN"."DF_GNB_SPPU_SCHD"."VALID_DAYS"%TYPE;
begin
  select max(s1.upto_dt), max(s1.valid_days)
	into p_schd_valid_upto_dt, p_schd_valid_days
	from "MIN"."DF_GNB_SPPU_SCHD" s1
	where s1.ind_type = p_ind_type
        and s1.from_ind_dt = (select max(s2.from_ind_dt) from "MIN"."DF_GNB_SPPU_SCHD" s2
						where s2.ind_type = p_ind_type 
						  and s2.from_ind_dt <= p_ind_dt);
  if p_ind_valid_upto_dt is not null
	then 
	  v_valid_upto_dt := p_ind_valid_upto_dt;
  elsif p_schd_valid_upto_dt is not null 
	then 
	  v_valid_upto_dt := p_schd_valid_upto_dt;
  elsif p_schd_valid_days <> 0 
	then 
	  v_valid_upto_dt := p_ind_dt + nvl(p_schd_valid_days, 0);
  else
	v_valid_upto_dt := to_date('31-DEC-2050', 'DD-MON-YYYY');
  end if;
  return (v_valid_upto_dt);
exception 
  when OTHERS
	then 
	if p_ind_valid_upto_dt is not null
		then 
		v_valid_upto_dt := p_ind_valid_upto_dt;
	else
		v_valid_upto_dt := to_date('31-DEC-2050','DD-MON-YYYY');
	end if;
	return (v_valid_upto_dt);
end;
/
grant execute on f_gnb_ind_valid_upto_dt to public
/ 
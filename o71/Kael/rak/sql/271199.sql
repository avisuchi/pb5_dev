alter table min.ti_itld add
(	lifo_value			number(12,2),
	fifo_value			number(12,2)
)
;

update min.tr_fa_detl 
	set orig_adj_id = null where orig_adj_id = 0;
commit ;

update min.tr_fa_detl 
	set adj_id = null where adj_id = 0;
commit ;

create unique index tr_fa_detl_i4 on min.tr_fa_detl(orig_adj_id)
;

create or replace 
function f_ar_ref( p_adj_id in number )
  return varchar2 
is
  v_ar_no varchar2(15);
  v_ar_dt date;
  
begin
	-- assumes the existence of unique index on orig_adj_id
	-- returns ar_ref only when orig_adj_id is matched
	
	if p_adj_id is null or p_adj_id = 0 then
		return null;
	end if;
	
	select fa.ref_no, fa.fa_date
		into v_ar_no, v_ar_dt
		from "MIN"."TR_FA" fa,
			"MIN"."TR_FA_DETL" fd
		where fd.orig_adj_id = p_adj_id 
		  and fd.fa_ix = fa.fa_ix;

	return rpad(nvl(v_ar_no,''),15) || to_char(v_ar_dt,'dd/mm/yy');
exception
when others then
	return null;
end ;          
/
grant execute on f_ar_ref to public
/

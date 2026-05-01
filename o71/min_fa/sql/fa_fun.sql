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
create or replace 
function f_doc_ac_detl(	p_fa_ix in number, 
				p_fa_detl_ix in number)
  return varchar2 
is
  v_rowno number(9,0);
  v_list varchar2(2000);
  v_curr_detl varchar2(100);
begin
-- this function used by cash book printing
-- a blank space is put otherwise the length test fails
-- space is removed on return
	v_list := ' ' ;
	v_rowno := 0;  

	for c_list in 
		( select ac_title, 
			drcr, 
			cq_no,
			amt,
			narration,
			slno	
			from "MIN"."DF_AC", "MIN"."TR_FA_DETL"
			where tr_fa_detl.ac_ix = df_ac.ac_ix and
				fa_ix = p_fa_ix and
				fa_detl_ix <> p_fa_detl_ix
				order by slno )
	loop	
		v_curr_detl := '';
		v_rowno := v_rowno + 1;
		v_curr_detl := 	rpad(nvl(c_list.ac_title,'-'),30)  
					||' '||nvl(c_list.drcr,'-')
					||lpad(ltrim(rtrim( to_char( abs(nvl(c_list.amt,0)), '999999999d99'))),13)
					||chr(13)||chr(10);
		if length( v_list ) <= 1950 then
			v_list := v_list||substr(v_curr_detl,1,50);
		end if;
	end loop;  
	return( substr( v_list, 2 ) );
end ;          
/
grant execute on f_doc_ac_detl to public
/


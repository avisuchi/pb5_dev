create or replace 
function f_os_list(	p_co_ix in number, 
				p_ac_ix in number, 
				p_adj_id in number)
  return varchar2 
is
  v_os_list varchar2(2000);
begin
-- a blank space is put otherwise the length test fails
-- space is removed on return
	v_os_list := ' ' ;
  
	if p_adj_id is null 
		then
		v_os_list := 'On A/c'||chr(13)||chr(10);
	end if;
	
	for c_os_list in 
		( select rpad(nvl( ref_no, '' ), 15) ref_no, 
			fa_date, 
			dept_ix,
			lpad(ltrim(rtrim( to_char( amt, '999999999d99PR'))),14) amt
			from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
			where tr_fa.fa_ix = tr_fa_detl.fa_ix and
				adj_id = p_adj_id and
				co_ix = p_co_ix and
				ac_ix = p_ac_ix 
				order by decode(adj_id, orig_adj_id,1,2), fa_date ) 
	loop
		if length( v_os_list ) < 1950 then
			v_os_list := v_os_list||
				c_os_list.ref_no || ' '||
				to_char( c_os_list.fa_date,'DD/MM/YY' )|| ' '||
				c_os_list.amt||chr(13)||chr(10);
		end if;
	end loop;  
	return( ltrim( v_os_list ) );
end ;          
/
grant execute on f_os_list to public
/

create or replace 
function f_os_amt(	p_co_ix in number, 
				p_ac_ix in number, 
				p_adj_id in number,
				p_as_on_dt in date)
  return number
is
  v_amt number(12,2);
begin
	select sum(nvl(amt,0))
		into v_amt	
		from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
		where tr_fa.fa_ix = tr_fa_detl.fa_ix and
			((adj_id = p_adj_id) or (adj_id is null and p_adj_id is null)) and
			co_ix = p_co_ix and
			ac_ix = p_ac_ix and
			fa_date <= nvl(p_as_on_dt, fa_date) 				
		group by adj_id, ac_ix, co_ix;
	return v_amt;
exception
when others	then
	v_amt := 0;
	return v_amt;
end ;          
/
grant execute on f_os_amt to public
/


create or replace 
function f_adj_and_cq_detl(	p_co_ix in number, 
					p_ac_ix in number, 
					p_adj_id in number,
					p_as_on_dt in date,
					p_cq_flg in number)
  return varchar2 
is
  v_rowno number(9,0);
  v_list varchar2(2000);
  v_curr_detl varchar2(100);
begin
-- a blank space is put otherwise the length test fails
-- space is removed on return
	v_list := ' ' ;
	v_rowno := 0;  
	for c_list in 
		( select rpad(nvl( ref_no,'-'), 16) c_ref_no, 
			fa_date, 
			decode(p_cq_flg,0,'',' '||rpad(nvl(cq_no,'-' ), 10)) c_cq_no,
			lpad(ltrim(rtrim( to_char( abs(amt), '999999999d99'))),12)||' '||drcr||'r' c_amt
			from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
			where tr_fa.fa_ix = tr_fa_detl.fa_ix and
				adj_id = p_adj_id and
				co_ix = p_co_ix and
				ac_ix = p_ac_ix and
				fa_date <= nvl(p_as_on_dt, fa_date) 				
				order by decode(adj_id, orig_adj_id,1,2), fa_date ) 
	loop
		v_curr_detl := '';
		v_rowno := v_rowno + 1;
		if v_rowno > 1 then
			v_curr_detl := c_list.c_ref_no 
					||' '||to_char( c_list.fa_date,'DD/MM/YY' )
					||c_list.c_cq_no
					||' '||c_list.c_amt;
				
			if length( v_list ) <= 1900 then
				v_list := v_list
					||v_curr_detl||chr(13)||chr(10);
			end if;
		end if;
	end loop;  
	return( substr(v_list,2));
end ;          
/
grant execute on f_adj_and_cq_detl to public
/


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
  v_ar_ref varchar(25);
  
begin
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
			slno,
			adj_id	
			from "MIN"."DF_AC", "MIN"."TR_FA_DETL"
			where tr_fa_detl.ac_ix = df_ac.ac_ix and
				fa_ix = p_fa_ix and
				fa_detl_ix <> p_fa_detl_ix
				order by slno )
	loop	
		v_curr_detl := '';
		v_ar_ref := null;
		v_rowno := v_rowno + 1;

		if c_list.adj_id > 0 then
			v_ar_ref := "MIN"."F_AR_REF"( c_list.adj_id );
		end if;

		v_curr_detl := 	rpad(nvl(c_list.ac_title,'-'),30)  
					||' '||nvl(c_list.drcr,'-')
					||lpad(ltrim(rtrim( to_char( abs(nvl(c_list.amt,0)), '999999999d99'))),13)
					||chr(13)||chr(10);
		if v_ar_ref is not null then
			v_curr_detl := v_curr_detl||'Adjt:'||v_ar_ref||chr(13)||chr(10);
		end if;

		if length( v_list ) + length( v_curr_detl ) <= 2000 then
			v_list := v_list||v_curr_detl;
		end if;
	end loop;  
	return( substr( v_list, 2 ) );
end ;          
/
grant execute on f_doc_ac_detl to public
/


create or replace 
function f_get_dept(p_dept_pb_concat in varchar2)
	return number
is
	n_dept_ix		number(18,0);
	n_pb_ix		number(18,0);
begin
	n_dept_ix := to_number(substr(p_dept_pb_concat, 1, 12));
	n_pb_ix := to_number(substr(p_dept_pb_concat, 13, 12));

	if n_dept_ix <> 0 then 
		return n_dept_ix;
	end if;

	n_dept_ix := null;
	select dept_ix into n_dept_ix
		from "MIN"."DF_PB_DEPT" 
		where pb_ix = n_pb_ix;

	return n_dept_ix;
	
exception
when others then
	n_dept_ix := null;
	return n_dept_ix;
end;
/
grant execute on f_get_dept to public
/

select * from sys.error$
/

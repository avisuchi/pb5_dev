//*****Remark Statement should be to correct
drop function min.f_os_list;
create 
function min.f_os_list(	p_co_ix  numeric, 
				p_ac_ix  numeric, 
				p_adj_id  numeric)
  returns varchar(500) 

  
begin
//-- a blank space is put otherwise the length test fails
//-- space is removed on return
	declare v_os_list varchar(500);
	set v_os_list = ' ' ;
  
	if p_adj_id is null 
		then
		set v_os_list = 'On A/c'||char(13)||char(10);
	end if;
	SELECT (list( string( "min"."df_pb"."pb_cd", ':', 
                       "min"."tr_fa"."ref_no", ' ',
                       dateformat( "min"."tr_fa"."fa_date", 'dd/mm/yy') , ' <',
                       "min"."tr_fa_detl"."amt", '> ') 
                     )) into v_os_list
    FROM "min"."df_pb",
			"min"."tr_fa",
			"min"."tr_fa_detl"
   WHERE ( "min"."tr_fa_detl"."fa_ix" = "min"."tr_fa"."fa_ix" ) and
         ( "min"."tr_fa"."pb_ix" = "min"."df_pb"."pb_ix" ) and
         ( "min"."tr_fa"."co_ix" = p_co_ix ) and
			( "min"."tr_fa_detl"."ac_ix" = p_ac_ix ) and
			( "min"."tr_fa_detl"."adj_id" = arg_adj_id )
GROUP BY "min"."tr_fa_detl"."adj_id";  
	if length( v_os_list) > 500 then
		set v_os_list = substr(v_os_list,1,500)
	end if;

	return( ltrim( v_os_list ) );
end ;          

grant execute on min.f_os_list to public
;
drop function min.f_os_amt;
create  
function min.f_os_amt(	p_co_ix  numeric, 
				p_ac_ix  numeric, 
				p_adj_id  numeric,
				p_as_on_dt  date)
  returns numeric(12,2)
  
begin
	declare v_amt numeric(12,2);
	select sum(isnull(amt,0))
		into v_amt	
		from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
		where tr_fa.fa_ix = tr_fa_detl.fa_ix and
			((adj_id = p_adj_id) or (adj_id is null and p_adj_id is null)) and
			co_ix = p_co_ix and
			ac_ix = p_ac_ix and
			fa_date <= isnull(p_as_on_dt, fa_date) 				
		group by adj_id, ac_ix, co_ix;
	return v_amt;
exception
when others	then
	set v_amt = 0;
	return v_amt;
end ;          

grant execute on min.f_os_amt to public;

//-----------
drop function min.f_adj_and_cq_detl;
create 
function min.f_adj_and_cq_detl(	p_co_ix  numeric, 
					p_ac_ix  numeric, 
					p_adj_id  numeric,
					p_as_on_dt  date,
					p_cq_flg  numeric,
					p_fa_ix	numeric)
  returns varchar(2000) 

  
begin
		declare v_rowno numeric(9,0);
  		declare v_list varchar(2000);
  		declare v_curr_detl varchar(100);		

set v_list = ' ' ;
set v_rowno = 0;  
FOR cq_detl AS cq_curs CURSOR FOR

( select left(isnull( ref_no,'-')||space(16), 16) c_ref_no, 
			fa_date, 
			(if p_cq_flg = 0 then '' else ' '||left(isnull(cq_no,'-' )||space(10), 10) endif) c_cq_no,
			left(space(12)||ltrim(rtrim( string( abs(amt)))),12)||' '||drcr||'r' c_amt
			from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
			where tr_fa.fa_ix = tr_fa_detl.fa_ix and
				adj_id = p_adj_id and
				co_ix = p_co_ix and
				ac_ix = p_ac_ix and
				fa_date <= nvl(p_as_on_dt, fa_date) 				
				order by  fa_date ) ;

DO
	set v_curr_detl = '';
	set v_rowno = v_rowno + 1;
	if v_rowno > 1 then
		set v_curr_detl = c_list.c_ref_no 
				||' '||dateformat( c_list.fa_date,'DD/MM/YY' )
				||c_list.c_cq_no
				||' '||c_list.c_amt;			
		if length( v_list ) <= 1900 then
			set v_list = v_list
				||v_curr_detl||chr(13)||chr(10);
		end if;
	end if;

END FOR;
return( substr(v_list,2));
end ;          

grant execute on min.f_adj_and_cq_detl to public
;
//--------------

drop function min.f_ar_ref;
create 
function min.f_ar_ref( p_adj_id  numeric )
  returns varchar(50)   
begin
	declare v_ar_no varchar(15);
  	declare v_ar_dt date;
	//-- assumes the existence of unique index on orig_adj_id
	//-- returns ar_ref only when orig_adj_id is matched
	
	if p_adj_id is null or p_adj_id = 0 then
		return null;
	end if;
	
	select fa.ref_no, fa.fa_date
		into v_ar_no, v_ar_dt
		from "MIN"."TR_FA" fa,
			"MIN"."TR_FA_DETL" fd
		where fd.orig_adj_id = p_adj_id 
		  and fd.fa_ix = fa.fa_ix;

	return left(isnull(v_ar_no,'')||space(15),15) || convert(varchar,v_ar_dt,3);
exception
when others then
	return null;
end ;          

grant execute on min.f_ar_ref to public
;


//create or replace 
//function f_doc_ac_detl(	p_fa_ix in numeric, 
//				p_fa_detl_ix in numeric)
//  return varchar 
//is
//  v_rowno numeric(9,0);
//  v_list varchar(2000);
//  v_curr_detl varchar(100);
//  v_ar_ref varchar(25);
//  
//begin
//-- a blank space is put otherwise the length test fails
//-- space is removed on return
//	v_list = ' ' ;
//	v_rowno = 0;  
//
//	for c_list in 
//		( select ac_title, 
//			drcr, 
//			cq_no,
//			amt,
//			narration,
//			slno,
//			adj_id	
//			from "MIN"."DF_AC", "MIN"."TR_FA_DETL"
//			where tr_fa_detl.ac_ix = df_ac.ac_ix and
//				fa_ix = p_fa_ix and
//				fa_detl_ix <> p_fa_detl_ix
//				order by slno )
//	loop	
//		v_curr_detl = '';
//		v_ar_ref = null;
//		v_rowno = v_rowno + 1;
//
//		if c_list.adj_id > 0 then
//			v_ar_ref = "MIN"."F_AR_REF"( c_list.adj_id );
//		end if;
//
//		v_curr_detl = 	rpad(nvl(c_list.ac_title,'-'),30)  
//					||' '||nvl(c_list.drcr,'-')
//					||lpad(ltrim(rtrim( to_char( abs(nvl(c_list.amt,0)), '999999999d99'))),13)
//					||char(13)||char(10);
//		if v_ar_ref is not null then
//			v_curr_detl = v_curr_detl||'Adjt:'||v_ar_ref||char(13)||char(10);
//		end if;
//
//		if length( v_list ) + length( v_curr_detl ) <= 2000 then
//			v_list = v_list||v_curr_detl;
//		end if;
//	end loop;  
//	return( substr( v_list, 2 ) );
//end ;          
///
//grant execute on f_doc_ac_detl to public
///
//
//
create 
function min.f_get_dept(p_dept_pb_concat varchar)
	returns numeric(18,0)
begin
	
	declare	n_dept_ix		numeric(18,0);
	declare n_pb_ix		numeric(18,0);

	set n_dept_ix = cast(substr(p_dept_pb_concat, 1, 12) as numeric(12,0));
	set n_pb_ix = cast(substr(p_dept_pb_concat, 13, 12) as numeric(12,0));

	if n_dept_ix <> 0 then 
		return n_dept_ix;
	end if;

	set n_dept_ix = null;
	select dept_ix into n_dept_ix
		from "MIN"."DF_PB_DEPT" 
		where pb_ix = n_pb_ix;

	return n_dept_ix;
	
exception
when others then
	set n_dept_ix = null;
	return n_dept_ix;
end;
;
grant execute on min.f_get_dept to public
;
//
//select * from sys.error$
///
//
create or replace 
function f_os_list ( p_co_ix in number, 
                     p_ac_ix in number, 
                     p_adj_id in number )
  return varchar2 
is
  v_os_list varchar2(2000);
begin
-- a blank space is put otherwise the length test fails
-- space is removed on return
  v_os_list := ' ' ;
  
  for c_os_list in 
    ( select nvl( ref_no, '' ) ref_no, 
             fa_date, 
             lpad(ltrim(rtrim( to_char( amt, '999999999d99PR'))),14)amt
        from "MIN"."TR_FA", "MIN"."TR_FA_DETL"
       where tr_fa.fa_ix = tr_fa_detl.fa_ix and
             adj_id = p_adj_id and
             co_ix = p_co_ix and
             ac_ix = p_ac_ix
       order by fa_date ) 
   loop
    if length( v_os_list ) < 1950 then
      v_os_list := v_os_list||
                 c_os_list.ref_no || ','||
                 to_char( c_os_list.fa_date,'DD-MM-YY' )|| ','||
                 c_os_list.amt||chr(13)||chr(10);
    end if;
  end loop;  
  return( ltrim( v_os_list ) );
end ;          
/
grant execute on f_os_list to public
/

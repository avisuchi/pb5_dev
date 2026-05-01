create or replace 
function f_chas_no(p_vhbl_ix in number)
 return varchar2 
is
  v_list varchar2(2000);
  v_curr_detl varchar2(100);
begin
-- a blank space is put otherwise the length test fails
-- space is removed on return
	v_list := ' ' ;
	for c_list in 
		( select chas_no 
			from "MIN"."TR_GNB_V_VHBL_DETL" vd, "MIN"."DF_GNB_CHAS" ch
			where vd.vhbl_ix = p_vhbl_ix
			  and	vd.chas_ix = ch.chas_ix			
			order by vd.slno ) 
	loop
		v_curr_detl := '';
		v_curr_detl := c_list.chas_no;  
		if length( v_list ) < 1950 then
			v_list := v_list
			||v_curr_detl||chr(13)||chr(10);
		end if;
	end loop;  
	return( substr( v_list, 2 ) );
end ;          
/
grant execute on f_chas_no to public
/

create or replace 
function f_chas_eng_no(p_vhbl_ix in number)
 return varchar2 
is
  v_list varchar2(2000);
  v_curr_detl varchar2(100);
begin
-- a blank space is put otherwise the length test fails
-- space is removed on return
	v_list := ' ' ;
	for c_list in 
		( select chas_no, eng_no 
			from "MIN"."TR_GNB_V_VHBL_DETL" vd, "MIN"."DF_GNB_CHAS" ch
			where vd.vhbl_ix = p_vhbl_ix
			  and	vd.chas_ix = ch.chas_ix			
			order by vd.slno ) 
	loop
		v_curr_detl := '';
		v_curr_detl := rpad(nvl(c_list.chas_no,'-'),16)||' '||rpad(nvl(c_list.eng_no,'-'),16);  
		if length( v_list ) < 1950 then
			v_list := v_list
			||v_curr_detl||chr(13)||chr(10);
		end if;
	end loop;  
	return( substr( v_list, 2 ) );
end ;          
/
grant execute on f_chas_eng_no to public
/



create or replace trigger tr_gnb_v_vhbl_detl_biu 
before insert or update 
on tr_gnb_v_vhbl_detl
for each row
begin
	if :new.doc_type = 'P' then
		:new.chas_ix_pur := :new.chas_ix;
		:new.chas_ix_sal := null;	
	elsif :new.doc_type = 'S' then
		:new.chas_ix_pur := null;	
		:new.chas_ix_sal := :new.chas_ix;
	else
		:new.chas_ix_pur := :new.chas_ix;
		:new.chas_ix_sal := :new.chas_ix;	
	end if;
end;
/

-- Use SQL Worksheet

create or replace function
f_remainder_itgroup(
	p_root_itgroup_ix in number)
return "MIN"."DF_ITGROUP"."ITGROUP_IX"%TYPE
is
	r_itgroup_ix "MIN"."DF_ITGROUP"."ITGROUP_IX"%TYPE;
begin
	select max(itgroup_ix)
	  into r_itgroup_ix
	  from "MIN"."DF_ITGROUP"
	 where incl_remaining_key = 'Y' || to_char(p_root_itgroup_ix);
		
	if r_itgroup_ix = null
		then r_itgroup_ix := null;
	end if;
	return r_itgroup_ix;	

exception
when others
	then
	r_itgroup_ix := null;
	return r_itgroup_ix;
end ;
/
grant execute on f_remainder_itgroup to public
/

create or replace function
f_itgroup(
	p_item_ix in number,
	p_root_itgroup_ix in number)
return "MIN"."DF_ITGROUP"."ITGROUP_IX"%TYPE
is
	r_itgroup_ix "MIN"."DF_ITGROUP"."ITGROUP_IX"%TYPE;
begin
	select max(itgroup_ix)
	  into r_itgroup_ix
	  from "MIN"."DF_ITGR"
	 where root_itgroup_ix = p_root_itgroup_ix
	   and item_ix = p_item_ix;

	if r_itgroup_ix = null
		then	r_itgroup_ix := f_remainder_itgroup( p_root_itgroup_ix );
	end if;
	return r_itgroup_ix;	
exception
when others
	then
	r_itgroup_ix := f_remainder_itgroup( p_root_itgroup_ix );
	return r_itgroup_ix;
end ;
/
grant execute on f_itgroup to public
/

create or replace function
f_is_remainder_item( 
	p_item_ix in number,
	p_root_itgroup_ix in number)
return char
is
	r_is_it char(1);
	w_itgr_ix "MIN"."DF_ITGR"."ITGR_IX"%TYPE;
begin
	select max(itgr_ix) into w_itgr_ix
	  from "MIN"."DF_ITGR"
	 where item_ix = p_item_ix
	   and root_itgroup_ix = p_root_itgroup_ix;

	if w_itgr_ix is null 
		then
		r_is_it := 'Y';
	else
		r_is_it := 'N';
	end if;

	return r_is_it;
exception
when others
	then
	r_is_it := 'Y';
	return r_is_it;
end ;
/
grant execute on f_is_remainder_item to public
/

create or replace function 
f_incl_remaining_key(
		p_root_itgroup_ix in number,
		p_itgroup_ix in number,
		p_incl_remaining in char)
return varchar2
is
	r_unique_val varchar2(50);
begin
	if p_incl_remaining = 'Y'
		then
		r_unique_val := 'Y' || to_char(p_root_itgroup_ix);
	else
		r_unique_val := 'N' || to_char(p_itgroup_ix) || ',' || to_char(p_root_itgroup_ix);
	end if;
	return r_unique_val;
end ;
/
grant execute on f_incl_remaining_key to public
/

create or replace trigger df_itgroup_biu 
before insert or update 
on df_itgroup
for each row
begin
	:new.incl_remaining_key := min.f_incl_remaining_key( :new.root_itgroup_ix, :new.itgroup_ix, :new.incl_remaining );
end;
/

--select * from sys.error$
--/
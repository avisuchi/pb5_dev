drop function min.f_incl_remaining_key;
drop function min.f_is_remainder_item;
drop function min.f_itgroup;
drop function min.f_remainder_itgroup;
//***************************
create  function
min.f_remainder_itgroup(
	p_root_itgroup_ix  numeric)
returns numeric
begin
	DECLARE r_itgroup_ix numeric;
	select max(itgroup_ix)
	  into r_itgroup_ix
	  from "MIN"."DF_ITGROUP"
	 where incl_remaining_key = 'Y' || cast(p_root_itgroup_ix as varchar);
		
	if r_itgroup_ix = null then 
		set r_itgroup_ix = null;
	end if;
	return r_itgroup_ix;	

exception when others
	then
	set r_itgroup_ix = null;
	return r_itgroup_ix;
end ;

grant execute on min.f_remainder_itgroup to public;

//***************************
create  function
min.f_itgroup(
	p_item_ix numeric,
	p_root_itgroup_ix  numeric)
returns numeric	
begin
	declare r_itgroup_ix  numeric;
	select max(itgroup_ix)
	  into r_itgroup_ix
	  from "MIN"."DF_ITGR"
	 where root_itgroup_ix = p_root_itgroup_ix
	   and item_ix = p_item_ix;

	if r_itgroup_ix = null	then	
		set r_itgroup_ix = f_remainder_itgroup( p_root_itgroup_ix );
	end if;
	return r_itgroup_ix;	
exception
when others	then
	set r_itgroup_ix = f_remainder_itgroup( p_root_itgroup_ix );
	return r_itgroup_ix;
end ;

grant execute on min.f_itgroup to public ;

//***************************
create function
min.f_is_remainder_item( 
	p_item_ix numeric,
	p_root_itgroup_ix numeric)
returns char	
	
begin
	declare r_is_it char(1);
   declare w_itgr_ix numeric;

	select max(itgr_ix) into w_itgr_ix
	  from "MIN"."DF_ITGR"
	 where item_ix = p_item_ix
	   and root_itgroup_ix = p_root_itgroup_ix;

	if w_itgr_ix is null then
		set r_is_it = 'Y';
	else
		set r_is_it = 'N';
	end if;

	return r_is_it;
exception
when others	then
	set r_is_it = 'Y';
	return r_is_it;
end ;

grant execute on min.f_is_remainder_item to public ;

//**************************
create  function 
min.f_incl_remaining_key(
		p_root_itgroup_ix  numeric,
		p_itgroup_ix  numeric,
		p_incl_remaining char)
returns varchar	
begin
	declare r_unique_val varchar(50);

	if p_incl_remaining = 'Y'	then
		set r_unique_val = 'Y' || cast(p_root_itgroup_ix as varchar);
	else
		set r_unique_val = 'N' || cast(p_itgroup_ix as varchar) || ',' || cast(p_root_itgroup_ix as varchar);
	end if;
	return r_unique_val;
end ;

grant execute on min.f_incl_remaining_key to public
;

//*********************
create  trigger df_itgroup_biu 
before insert , update 
on min.df_itgroup
REFERENCING OLD AS old_itgr NEW AS new_itgr
for each row
begin
	set new_itgr.incl_remaining_key = min.f_incl_remaining_key( new_itgr.root_itgroup_ix, new_itgr.itgroup_ix, new_itgr.incl_remaining );
end;
-- system variables table 
--
create table min_const
(  min_const_ix number(18,0) constraint min_const_pk primary key,
   const_user 	varchar2(50) NOT NULL,
   const_name 	varchar2(50) NOT NULL,
   const_value 	varchar2(50),
   const_default varchar2(50),
   const_remarks varchar2(100)
)
/
grant select on min_const to min_user
/
--
--  function to get the value of a variable from minsys_var
--
--  usage char <var_value> = get_var_value ( <user_name>, <var_name> ) */
--
create or replace function get_var_value
  ( p_const_user varchar2,
    p_const_name varchar2 )
Return varchar2 
is
  v_var_value     varchar2(100);
  v_var_default_value varchar2(100);
begin

  select ltrim( rtrim( const_value) ), ltrim( rtrim( const_default ) )
    into v_var_value, v_var_default_value
    from min_const
   where upper( ltrim( rtrim( p_const_user ) ) ) = 
         upper( ltrim( rtrim( const_user ) ) ) and 
         upper( ltrim( rtrim( p_const_name ) ) ) = 
         upper( ltrim( rtrim( const_name ) ) );

  if ( v_var_value <> ' ' ) then
    return v_var_value;
  else
    return v_var_default_value;
  end if;

exception
  when others then
      return ' ';
end get_var_value;  
/
grant execute on get_var_value to min_user
/

create or replace 
function f_num_sign ( p_num    in number )
  return string
is
begin

  if p_num > 0 then
    return 'A' ;
  else
    if p_num < 0 then 
      return 'Z' ;
    else
      return( null ) ;
    end if ;
  end if ;
end ;          
/
grant execute on f_num_sign to min_user
/

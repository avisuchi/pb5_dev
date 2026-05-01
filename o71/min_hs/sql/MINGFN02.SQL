--    1. create_seq to create procedure with min & max value
--         and grant access for execution

/*   

    Procedure to create a sequence with minimum & maximum value as 
    specified for this_site and grant access on select to min_user

      create_seq( <seq_name> )
   
    The following must exist for this procedure to execute
      Variable 'this_site' in table minsys_var
      row with site_ix = value of variable this_site in table
        df_site
    access only by min                                SM 28.Dec.96

*/
create or replace procedure create_seq( seq_name char )
is
  v_seq_min      number;
  v_seq_max      number;
  v_cursor       integer;
  v_status       integer;
  v_sql_stmt     varchar2(200);

begin
   
  select site_seq_min, site_seq_max
    into v_seq_min, v_seq_max
    from df_site
   where site_ix = to_number( get_var_value( 'minsys' , 'this_site' ) );

   v_cursor := dbms_sql.open_cursor;

--
   v_sql_stmt := 'create sequence ' || seq_name
                 || ' minvalue ' || to_char( v_seq_min )
                 || ' maxvalue ' || to_char( v_seq_max );

   dbms_sql.parse( v_cursor, v_sql_stmt , dbms_sql.v7 );
--
   v_sql_stmt := 'grant select on ' || seq_name
                 || ' to min_user' ;

   dbms_sql.parse( v_cursor, v_sql_stmt , dbms_sql.v7 );
--

   dbms_sql.close_cursor( v_cursor );

end create_seq;
/

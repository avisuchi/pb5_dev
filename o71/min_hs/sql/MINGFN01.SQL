/* library of standard procedures required by Minisoft application

     2. is_exist_wocase
     3. is_exist_in_cosite_wocase
*/

/**************function to verify if a value exists in a column
               regardless of case. sometime in the future possibly
               a check to remove intermediate extra spaces may be included
               be cautious of numeric values inserted with to_char function - verify ?
  <return_value number = isexistwocase( <tablename>, <columnname>, <columnvalue> )
*/
create or replace function is_exist_wocase
   ( table_name char, 
     column_name char,
     column_value char)
return integer is
    v_no_of_rows         number;
    v_cursor             integer;
    v_status             integer;
    v_sql_stmt           char(500);
begin

  v_sql_stmt := 'select count(*) from ' || table_name || 
                ' where upper ( ltrim( rtrim( ' || column_name || 
                ' ) ) )= upper ( ltrim( rtrim( :col_val ) ) ) ';

  v_cursor := dbms_sql.open_cursor;
  dbms_sql.parse( v_cursor, v_sql_stmt, dbms_sql.v7 );
  dbms_sql.bind_variable( v_cursor, ':col_val' , column_value );
  dbms_sql.define_column( v_cursor, 1, v_no_of_rows );
  v_status := dbms_sql.execute( v_cursor );
  if dbms_sql.fetch_rows( v_cursor ) > 0 then
    dbms_sql.column_value( v_cursor, 1, v_no_of_rows );
  else
    v_no_of_rows := -1;  
  end if;
  dbms_sql.close_cursor( v_cursor );
  return v_no_of_rows;

end is_exist_wocase;
/
/**************function to verify if a value exists in a column within a cosite_ix
               regardless of case. sometime in the future possibly
               a check to remove intermediate extra spaces may be included
               and also this may polymorphise with is_exist_wocase. Note
               that the last parameter is the only extra parameter
               be cautious of numeric values inserted with to_char function 
               when checking numeric values - verify ?
  <return_value number = isexistwocase( <tablename>, <columnname>, <columnvalue> ,
                                         <cosite_ix>)
*/
create or replace function is_exist_in_cosite_wocase
    ( table_name char, 
      column_name char,
      column_value char,
      p_cosite_ix number)
return integer is
    v_no_of_rows         number;
    v_cursor             integer;
    v_status             integer;
    v_sql_stmt           char(500);
begin

  v_sql_stmt := 'select count(*) from ' || table_name || 
                ' where upper ( ltrim( rtrim( ' || column_name || 
                ' ) ) )= upper ( ltrim( rtrim( :col_val ) ) ) ' ||
                ' and cosite_ix = :a_cosite_ix ';

  v_cursor := dbms_sql.open_cursor;
  dbms_sql.parse( v_cursor, v_sql_stmt, dbms_sql.v7 );

  dbms_sql.bind_variable( v_cursor, ':col_val' , column_value );
  dbms_sql.bind_variable( v_cursor, ':a_cosite_ix' , p_cosite_ix );

  dbms_sql.define_column( v_cursor, 1, v_no_of_rows );
  v_status := dbms_sql.execute( v_cursor );
  if dbms_sql.fetch_rows( v_cursor ) > 0 then
    dbms_sql.column_value( v_cursor, 1, v_no_of_rows );
  else
    v_no_of_rows := -1;  
  end if;
  dbms_sql.close_cursor( v_cursor );
  return v_no_of_rows;

end is_exist_in_cosite_wocase;
/

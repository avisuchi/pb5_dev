//
//select e.slno,e.emp_full_name,a.att_type,att_date,e.emp_ix
//from min.tr_py_daily_att a,min.df_py_emp e
//where a.emp_ix = e.emp_ix 
//and e.book_ix  = 519000005903 
//and a.att_date = '2000-05-28'
//order by 1 ;
//
//
//  UPDATE min.tr_py_daily_att  
//     SET att_date = {d '2000-05-29' }
//   from (select emp_ix from min.df_py_emp
//         where min.df_py_emp.book_ix =  519000005903)em
//  WHERE a.min.tr_py_daily_att.att_date = {d '2000-05-28' } 
//     AND em.emp_ix = min.tr_py_daily_att.emp_ix ;
//  
//
//select * from min.tr_py_daily_att
//where part_of_day > 0
//and att_type = 'A' ;

//UPDATE min.tr_py_daily_att  
//   SET part_of_day = 0
// where att_type = 'A' ;
//commit ;

//select * from min.df_book
//where book_ix = 519000003597 ;
//select * from min.df_py_emp
//where emp_ix = 519000003636 ;
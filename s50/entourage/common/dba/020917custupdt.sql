alter table min.df_cust add ( sales_emp_ix numeric( 18,0 ));
alter table min.df_cust add foreign key ( sales_emp_ix ) 
			references min.df_py_emp( emp_ix );

alter table min.df_cust add ( ac_emp_ix numeric( 18,0 ));
alter table min.df_cust add foreign key ( ac_emp_ix ) 
			references min.df_py_emp( emp_ix );

alter table min.df_cust add(bnq_emp_ix numeric(18,0),
foreign key bnq_emp_ix (bnq_emp_ix)	references min.df_py_emp (emp_ix));
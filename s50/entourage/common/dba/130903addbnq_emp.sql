alter table min.df_cust add(bnq_emp_ix numeric(18,0),
foreign key bnq_emp_ix (bnq_emp_ix)	references min.df_py_emp (emp_ix));
alter table min.tr_hguest add(bnq_emp_ix numeric(18,0),
foreign key bnq_emp_ix (bnq_emp_ix)	references min.df_py_emp (emp_ix));
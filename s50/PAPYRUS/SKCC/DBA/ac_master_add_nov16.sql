alter table min.df_ac add(grade varchar(10),
									salesman2_ix numeric(18,0)  references min.df_salesman(salesman_ix));
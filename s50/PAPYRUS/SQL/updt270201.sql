update min.df_salesman
   set min_mid = 'd_df_salesman_1'
where min_mid is null ;

commit ;

alter table min.df_ac_z add(salesman_ix numeric (18,0));
alter table min.df_ac_z add(foreign key salesman_ix (salesman_ix) references min.df_salesman);

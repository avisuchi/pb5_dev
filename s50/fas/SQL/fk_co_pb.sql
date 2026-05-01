alter table min.df_co
add pb_ix numeric(18,0);

alter table min.df_co
add foreign key fk_co_pb_ix (pb_ix)	
		references min.df_pb;
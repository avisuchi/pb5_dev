alter table	 min.df_agent
	add foreign key fk_agt_ac_ix (ac_ix)	
		references min.df_ac;

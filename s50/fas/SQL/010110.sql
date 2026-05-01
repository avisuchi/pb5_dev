alter table min.tr_cons
add sub_agent_ix numeric(18,0);

alter table min.tr_cons
add foreign key fk_sub_agt_ix (sub_agent_ix)	
		references min.df_agent;
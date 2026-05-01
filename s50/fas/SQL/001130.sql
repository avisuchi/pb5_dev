CREATE  INDEX "idx_agt_ac_ix"
        ON "min"."df_agent"
        ("ac_ix" );

alter table	 min.df_agent
	add foreign key fk_agt_ac_ix (ac_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

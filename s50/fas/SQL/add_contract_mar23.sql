alter table min.df_contract add (co_ix numeric (18,0));
ALTER TABLE "min"."df_contract"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;
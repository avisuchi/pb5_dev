alter table min.df_st add(ac_ix numeric (18,0));
alter table min.df_st add(FOREIGN KEY "ac_ix" ("ac_ix") REFERENCES "min"."df_ac");
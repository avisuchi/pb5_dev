//alter table min.df_cost add(ac_ix numeric (18,0));
//alter table min.df_cost add(FOREIGN KEY "ac_ix" ("ac_ix") REFERENCES "min"."df_ac");
alter table min.df_item add(cost_ix numeric (18,0));
alter table min.df_item add(FOREIGN KEY "cost_ix" ("cost_ix") REFERENCES "min"."df_cost");
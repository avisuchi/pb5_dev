alter table min.tr_pmnt_adv add(cr_ac1_ix numeric(18,0),cr_ac1_amt numeric(10,2));
ALTER TABLE "min"."tr_pmnt_adv"
	ADD FOREIGN KEY "cr_ac1_ix" ("cr_ac1_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

update min.tr_pmnt_adv
set cr_ac1_amt = 0
where cr_ac1_amt is null
;
commit ;
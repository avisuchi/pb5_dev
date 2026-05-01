alter table min.tr_mtf_drnt add(mpurch_ix bigint,
										  tds_perc numeric (8,2),
										  tds_amt  numeric (10,2));
alter table min.tr_mtf_drnt add(FOREIGN KEY "mpurch_ix" ("mpurch_ix") REFERENCES "min"."tr_mpurch");										  		 	
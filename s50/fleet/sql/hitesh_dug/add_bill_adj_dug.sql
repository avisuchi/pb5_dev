alter table min.tr_bill add(
									 adj_perc numeric(8,2),
									 adj_amt numeric(10,2));

update min.tr_bill
set adj_perc  = 0,adj_amt  = 0
where adj_perc is null
;
commit
;

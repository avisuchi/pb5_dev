alter table min.tr_mpurch add( tot_adj numeric (10,2));

alter table min.tr_mpurch_detl add( adj_rate numeric (10,2),
												adj_amt numeric (10,2),
												net_amt	numeric (10,2)) ;


update min.tr_mpurch
set tot_adj = 0
where tot_adj is null ;

update min.tr_mpurch_detl
set adj_rate = 0
where adj_rate is null ;

update min.tr_mpurch_detl
set adj_amt = 0
where adj_amt is null ;

update min.tr_mpurch_detl
set net_amt = amt
where (adj_amt is null or adj_amt = 0) ;
alter table min.tr_inv add(adj_amt numeric(10,2));
update min.tr_inv
set adj_amt = 0
where adj_amt is null ;
commit ;
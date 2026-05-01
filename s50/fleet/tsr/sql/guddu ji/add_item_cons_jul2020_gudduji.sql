alter table min.tr_cons modify item_rate numeric(10,2);
alter table min.tr_cons add(sale_trans_qnty numeric(9,3));

update min.tr_cons
 set sale_trans_qnty = 0 
where sale_trans_qnty is null;
commit ;
 

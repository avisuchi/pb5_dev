alter table min.tr_purch
add (order_ix numeric(18,0) 
		references min.tr_porder(order_ix));
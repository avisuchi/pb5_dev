//reference of order in the delivery details

alter table min.tr_dely_detl
add order_detl_ix numeric(18,0)
references min.tr_order_detl(order_detl_ix);
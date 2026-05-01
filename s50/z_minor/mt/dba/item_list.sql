select  max(i.item_title), max(od.narration),sum(od.qnty), max(dely.pend_qnty),
		  max(od.order_detl_ix)
from min.tr_order_detl od,
	  min.df_item i,
	  (select sum(qnty) as pend_qnty,
				 max(order_detl_ix) as order_detl_ix
		from min.tr_dely_detl dd,
			  min.df_item it
		where dd.item_ix = it.item_ix 
		group by dd.item_ix, dd.narr) as dely
where od.item_ix = i.item_ix and
		od.order_detl_ix = dely.order_detl_ix 
group by od.item_ix , od.narration;

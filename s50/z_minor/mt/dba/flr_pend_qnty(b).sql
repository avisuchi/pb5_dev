//select sum(qnty) as issu_qnty,
//		 max(item_ix) as item_ix,
//		 max(narr) as color ,
//		 order_detl_ix
//from  min.tr_dely_detl  
//group by order_detl_ix;

select sum(qnty) as ord_qnty,min.tr_order_detl.item_ix as item_ix , min.tr_order_detl.narration as narration,
		 max(dely.dely_qnty) as dely_qnty,
		 (ord_qnty - dely_qnty) as pend_qnty
from min.tr_order_detl
	  left outer join
	  (select isnull(sum(qnty),0) as dely_qnty,item_ix,narr
		  from min.tr_dely_detl
		  group by item_ix , narr) as dely on dely.item_ix = min.tr_order_detl.item_ix and dely.narr = min.tr_order_detl.narration
where min.tr_order_detl.over= 'N'
group by min.tr_order_detl.item_ix ,min.tr_order_detl.narration
order by 2;

//select sum(qnty)
//from min.tr_dely_detl
//group by item_ix, narr;
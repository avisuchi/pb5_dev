  SELECT min.tr_order_detl.min_uid,   
         min.tr_order_detl.min_mid,   
         min.tr_order_detl.min_stat,   
         min.tr_order_detl.order_detl_ix,   
         min.tr_order_detl.order_ix,   
         min.tr_order_detl.item_ix,   
         min.tr_order_detl.item_ty_ix,   
         (min.tr_order_detl.qnty - isnull(dely.issu_qnty,0)) as pend_qnty,
         min.tr_order_detl.dely_date,   
         min.tr_order_detl.rate,   
         min.tr_order_detl.slno,   
         min.tr_order_detl.over,   
         min.tr_order_detl.narration,   
         min.tr_order.cust_ac_ix,   
         min.tr_order.order_no,   
         min.tr_order.over,   
         min.tr_order.order_ix  
    FROM min.tr_order_detl
			left outer join 
			(select sum(qnty) as issu_qnty,
					  order_detl_ix
				from  min.tr_dely_detl  
				group by order_detl_ix) as dely on min.tr_order_detl.order_detl_ix = dely.order_detl_ix,
         min.tr_order  
    where min.tr_order_detl.qnty > isnull(dely.issu_qnty,0) and
			( min.tr_order.order_ix = min.tr_order_detl.order_ix ) and 
         ( min.tr_order_detl.over = 'N' ) ;
	
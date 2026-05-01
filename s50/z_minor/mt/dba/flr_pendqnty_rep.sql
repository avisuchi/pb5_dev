 SELECT  min.df_item.item_title,
			min.tr_order_detl.narration, 
			min.tr_order.order_dt,
			min.tr_order.order_no,   
			min.tr_order_detl.min_uid,   
         min.tr_order_detl.min_mid,   
         min.tr_order_detl.min_stat,   
         min.tr_order_detl.order_detl_ix,   
         min.tr_order_detl.order_ix,   
         min.df_item.item_ix,   
         min.tr_order_detl.item_ty_ix,   
         (min.tr_order_detl.qnty - isnull(dely.issu_qnty,0)) as pend_qnty,   
         min.tr_order_detl.dely_date,   
         min.tr_order_detl.rate,   
         min.tr_order_detl.slno,   
         min.tr_order_detl.over,   
         min.df_ac.ac_ix,   
         min.tr_order.over,   
         min.tr_order.order_ix,
			min.df_item.item_cd,
			floor.floor_qnty as flr_qnty,
			(pend_qnty - flr_qnty) as flr_pend_qty
			
    FROM min.tr_order_detl
			left outer join 
			(select isnull(sum(qnty),0) as issu_qnty,
					  order_detl_ix
			from  min.tr_dely_detl  
			group by order_detl_ix) as dely on min.tr_order_detl.order_detl_ix = dely.order_detl_ix
			left outer join
			(select isnull(sum(qnty),0) as floor_qnty,
					  item_ix ,
					  narration
			from    min.tr_floor_detl
			group by item_ix , narration) as floor on floor.item_ix = min.tr_order_detl.item_ix and floor.narration = min.tr_order_detl.narration,
         min.tr_order  ,
			min.df_ac   ,
			min.df_item 
			
    WHERE (min.tr_order_detl.qnty > isnull(dely.issu_qnty,0)) and
			( min.tr_order.order_ix = min.tr_order_detl.order_ix ) and 
			( min.df_ac.ac_ix = min.tr_order.cust_ac_ix) and 
			( min.df_item.item_ix = min.tr_order_detl.item_ix ) and
//         ( min.tr_order.cust_ac_ix = :arg_cust_ix or :arg_cust_ix is null ) AND  
//			( min.tr_order_detl.item_ix = :arg_item_ix or :arg_item_ix is null) and
//			( min.tr_order.order_dt >= :arg_fr_dt or :arg_fr_dt is null) and
//			( min.tr_order.order_dt <= :arg_to_dt or :arg_to_dt is null) and
//			( min.tr_order_detl.narration = :arg_desc or :arg_desc is null) and
//			( min.tr_order.co_ix = :arg_co_ix or :arg_co_ix is null) and
         ( min.tr_order_detl.over = 'N' ) 
    order by 1,2,3,4 ,5;

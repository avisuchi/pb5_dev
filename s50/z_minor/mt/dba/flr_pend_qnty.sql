  SELECT min.df_item.item_title,
			flr.narration, 
//			min.df_ac.ac_title  ,  
//         min.df_item.item_ix,   
//         min.tr_order_detl.item_ty_ix,   
         (min.tr_order_detl.qnty - isnull(dely.issu_qnty,0)) as pend_qnty,  
			dely.qnty, 
//         min.tr_order_detl.dely_date,   
//         min.tr_order_detl.rate,   
//         min.tr_order_detl.slno,   
//         min.tr_order_detl.over,   
//         min.df_ac.ac_ix,   
//         min.tr_order.over,   
//         min.tr_order.order_ix,
			min.df_item.item_cd,
			(pend_qnty - flr.flr_qnty) as flr_qnty
			
    FROM min.tr_order_detl
			left outer join
			(select sum(qnty) as issu_qnty,sum(min.tr_dely_detl.qnty) as qnty,
					  order_detl_ix
			from  min.tr_dely_detl  
			group by order_detl_ix) as dely on min.tr_order_detl.order_detl_ix = dely.order_detl_ix,
//         min.tr_order  ,
//			min.df_ac   ,
			(select sum(qnty) as flr_qnty,item_ix,item_ty_ix,narration
			 from min.tr_floor_detl
			 group by item_ix, item_ty_ix,narration) as flr,
			min.df_item,
			min.df_item_ty ,
			min.tr_order_detl
    WHERE (min.tr_order_detl.qnty > isnull(dely.issu_qnty,0)) and
			 //(min.tr_order_detl.order_detl_ix = dely.order_detl_ix) and
			//( min.tr_order.order_ix = min.tr_order_detl.order_ix ) and 
			//( min.df_ac.ac_ix = min.tr_order.cust_ac_ix) and 
			( min.df_item.item_ix = min.tr_order_detl.item_ix ) and
			( flr.item_ix = min.df_item.item_ix) and
			( flr.item_ty_ix = min.df_item_ty.item_ty_ix) and
			( flr.narration = min.tr_order_detl.narration) and
//         ( min.tr_order.cust_ac_ix = :arg_cust_ix or :arg_cust_ix is null ) AND  
//			( min.tr_order_detl.item_ix = :arg_item_ix or :arg_item_ix is null) and
//			( min.tr_order.order_dt >= :arg_fr_dt or :arg_fr_dt is null) and
//			( min.tr_order.order_dt <= :arg_to_dt or :arg_to_dt is null) and
//			( min.tr_order_detl.narration = :arg_desc or :arg_desc is null) and
//			( min.tr_order.co_ix = :arg_co_ix or :arg_co_ix is null) and
         ( min.tr_order_detl.over = 'N' ) 
    order by 1,2,3,4 ,5;

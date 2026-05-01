 SELECT  min.df_item.item_title, 
			min.tr_order_detl.narration,
			
         min.df_item.item_ix,   
         min.tr_order_detl.item_ty_ix,   
         (min.tr_order_detl.qnty - isnull(dely.issu_qnty,0)) as pend_qnty,   
         min.tr_order_detl.dely_date,   
         min.tr_order_detl.rate,   
         min.tr_order_detl.slno,   
         min.tr_order_detl.over 
        
       
    FROM min.tr_order_detl
			left outer join 
			(select sum(qnty) as issu_qnty,
					  order_detl_ix
			from  min.tr_dely_detl  
			group by order_detl_ix) as dely on min.tr_order_detl.order_detl_ix = dely.order_detl_ix,
         			
			min.df_item
    WHERE (min.tr_order_detl.qnty > isnull(dely.issu_qnty,0)) and
			//( min.tr_order.order_ix = min.tr_order_detl.order_ix ) and 
			//( min.df_ac.ac_ix = min.tr_order.cust_ac_ix) and 
			( min.df_item.item_ix = min.tr_order_detl.item_ix ) and
       //  ( min.tr_order.cust_ac_ix = :arg_cust_ix or :arg_cust_ix is null ) AND  
			//( min.tr_order_detl.item_ix = :arg_item_ix or :arg_item_ix is null) and
			//( min.tr_order.order_dt >= :arg_fr_dt or :arg_fr_dt is null) and
			////( min.tr_order.order_dt <= :arg_to_dt or :arg_to_dt is null) and
			//( min.tr_order_detl.narration = :arg_desc or :arg_desc is null) and
			//( min.tr_order.co_ix = :arg_co_ix or :arg_co_ix is null) and
         ( min.tr_order_detl.over = 'N' ) 
    order by 1,2,3,4 ,5;

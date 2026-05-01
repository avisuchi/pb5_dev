select ql.qlty_ix,
		 isnull(op.rate,0) as op_rate,
		 isnull(cl.rate,0) as cl_rate			

	from 	min.df_qlty		ql ,
			(select max(o.item_ix) qlty_ix,max(o.rate) rate 
			 from min.ti_itld o where o.co_ix = isnull(null,o.co_ix) and
						o.qnty < 0 and o.itld_dt = 
							(select max(itld_dt) from min.ti_itld i
								where o.item_ix = i.item_ix and
										i.co_ix = isnull(null,i.co_ix) and
										i.qnty < 0 and i.itld_dt < date('1999-04-01') )
				group by o.item_ix) op,
			(select max(o.item_ix) qlty_ix,max(o.rate) rate 
			 from min.ti_itld o where o.co_ix = isnull(null,o.co_ix) and
						o.qnty < 0 and o.itld_dt = 
							(select max(itld_dt) from min.ti_itld i
								where o.item_ix = i.item_ix and
										i.co_ix = isnull(null,i.co_ix) and
										i.qnty < 0 and i.itld_dt < date('2000-04-01') )
				group by o.item_ix) cl

	where ql.qlty_ix *= op.qlty_ix
	  and ql.qlty_ix *= cl.qlty_ix

order by ql.qlty_ix
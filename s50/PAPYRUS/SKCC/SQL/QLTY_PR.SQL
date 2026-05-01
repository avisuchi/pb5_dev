select 	ql.qlty_title,
			ql.qlty_cd,
			ql.size1,
			ql.size2,
			ql.qlty_ix,
			ql.gsm as gsm,
			ql.ream_wt as ream_wt,

			sum(if (it.itld_dt < isnull(datetime(date('1999-04-01')),it.itld_dt)) 
					then isnull(it.qnty,0) else 0.00 endif) as ob_qnty,

			sum(if (it.itld_dt >= isnull(datetime(date('1999-04-01')),it.itld_dt)) 
						and (isnull(it.qnty,0) > 0) 
					then isnull(it.qnty,0) else 0.00 endif) as rec_qnty,

			sum(if (it.itld_dt >= isnull(datetime(date('1999-04-01')),it.itld_dt)) 
						and (isnull(it.qnty,0) < 0) 
					then isnull(it.qnty,0) else 0.00 endif) as iss_qnty,

			sum(if (it.itld_dt >= isnull(datetime(date('1999-04-01')),it.itld_dt)) 
						and (isnull(it.qnty,0) > 0) 
					then isnull(it.value,0) else 0.00 endif)	purch_value,
			
			0.00 as sales_value,
			max(isnull(op.rate,0)) as op_rate,
			max(isnull(cl.rate,0)) as cl_rate			

	from 	"min"."ti_itld" it  ,  
			min.df_qlty		ql ,
			(select max(o.item_ix) qlty_ix,max(o.rate) rate 
			 from min.ti_itld o where
						o.qnty < 0 and o.itld_dt = 
							(select max(itld_dt) from min.ti_itld i
								where o.item_ix = i.item_ix and
										i.qnty < 0 and i.itld_dt < date('1999-04-01') )
				group by o.item_ix) op,
			(select max(o.item_ix) qlty_ix,max(o.rate) rate 
			 from min.ti_itld o where
						o.qnty < 0 and o.itld_dt = 
							(select max(itld_dt) from min.ti_itld i
								where o.item_ix = i.item_ix and
										i.qnty < 0 and i.itld_dt < date('2000-03-31') )
				group by o.item_ix) cl

	where it.item_ix = ql.qlty_ix
	  and it.co_ix = isnull(null, it.co_ix)
	  and it.item_ix *= op.qlty_ix
	  and it.item_ix *= cl.qlty_ix	  
	  and ql.qlty_cd >= isnull(null, ql.qlty_cd)
	  and ql.qlty_cd <= isnull(null, ql.qlty_cd)
	  and it.itld_dt <= isnull(datetime(date('2000-03-31')),it.itld_dt)

	group	by ql.qlty_ix,ql.qlty_title, ql.qlty_cd, ql.size1,ql.size2,ql.gsm,ql.ream_wt
   order by ql.qlty_title, ql.qlty_cd
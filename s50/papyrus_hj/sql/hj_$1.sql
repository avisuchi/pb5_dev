select 	ql.qlty_ix,
			ql.qlty_cd,
			ql.qlty_title,
			ql.qlty_gsm,
			ql.qlty_size1,
			ql.qlty_size2,
			ql.qlty_ream_wt,
			sum (isnull(it.qnty,0)) as bl_qnty
			
	from 	min.vti_itld_prd	it,
			min.df_qlty			ql	

where		it.qlty_ix = ql.qlty_ix	
and		it.itld_dt < date('2003/12/06') 
and		not exists	(	select	(ih.co_no) as co_no,
											(id.qlty_ix) as qlty_ix,			
											(id.qnty) as ind_qnty,			
											isnull(	(	select	sum(qnty)	
															from		min.tr_inv_detl	
															where		min.tr_inv_detl.indent_detl_ix = id.indent_detl_ix 
														),	0	) as inv_qnty	
								from		min.tr_indent			ih,
											min.tr_indent_detl	id		 
								where		(id.indent_ix = ih.indent_ix) 
								and		(ih.co_dt <= date('2003/12/06')) 	
								and      (id.completed = 'N') 	
								and		(id.qnty >= isnull(inv_qnty,0)+200)	
								and		(id.qlty_ix = it.qlty_ix)		
							)

group	by ql.qlty_ix, ql.qlty_cd, ql.qlty_title, ql.qlty_gsm, ql.qlty_size1,
			ql.qlty_size2, ql.qlty_ream_wt 	

having	bl_qnty > 0
				
order by ql.qlty_title 	

;	




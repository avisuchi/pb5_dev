select	(it.item_cd) as item_cd,
			(it.item_title) as item_title,
			(it.item_uom) as item_uom,
			(ir.item_idno) as item_idno,
			(ir.rcpt_dt) as rcpt_dt,
			(ir.slno) as slno,
			(ir.idno_rcpt_ix) as idno_rcpt_ix,
			(isnull(ir.qnty,0)) as rcpt_qty,
			(isnull(ii.qnty,0)) as issu_qty,
			(rcpt_qty - issu_qty) as bal_qty	
from		min.df_item			it,	
			min.ti_itld 		ti,	
			min.tr_idno_rcpt	ir		
			left outer join	min.tr_idno_issu	ii	on	ir.idno_rcpt_ix = ii.idno_rcpt_ix	
where		(ir.itld_ix = ti.itld_ix)	
and		(ti.item_ix = it.item_ix)		
//and		(ti.co_ix = :arg_co_ix)	
//and		(ti.godown_ix = :arg_godown_ix or :arg_godown_ix is null)	
//and		(ti.item_ix = :arg_item_ix or :arg_item_ix is null)	
//and		(ir.rcpt_dt <= :arg_ason_dt or :arg_ason_dt is null)	
//and		(ii.issu_dt > :arg_ason_dt or ii.issu_dt is null)	
and		(bal_qty <> 0)		
and		(it.idno_yn = 'Y')	
order by	1	

;		

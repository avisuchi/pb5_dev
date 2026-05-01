select	(ir.item_idno) as item_idno,
			(it.item_title) as item_title,
			(ir.rcpt_dt) as rcpt_dt,
			(ir.slno) as slno,
			(ir.idno_rcpt_ix) as idno_rcpt_ix	
from		min.df_item			it,	
			min.ti_itld 		ti,	
			min.tr_idno_rcpt	ir		
where		(ir.itld_ix = ti.itld_ix)	
and		(ti.item_ix = it.item_ix)		
and		not exists	(	select	null	
								from		min.tr_idno_issu	ii	
								where		(ir.idno_rcpt_ix = ii.idno_rcpt_ix)	
								and		(ii.issu_dt > :arg_ason_dt or ii.issu_dt is null)	
							)	
and		(ti.co_ix = :arg_co_ix)	
and		(ti.godown_ix = :arg_godown_ix)	
and		(ir.rcpt_dt <= :arg_ason_dt or :arg_ason_dt is null)	
order by	1
	
;


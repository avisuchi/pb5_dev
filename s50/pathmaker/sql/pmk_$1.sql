select	(ac.act_cd) as act_cd,	
			(ac.act_title) as act_title,	
			(ir.slno) as slno,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(ir.qnty_reqd) as qnty_reqd	

from		min.df_act				ac,	
			min.df_item				it,	
			min.df_item_reqd		ir		

where		(ir.act_ix = ac.act_ix)	
and		(ir.item_ix = it.item_ix)	

;	




drop view	min.vti_itld_cft	;


create view 	min.vti_itld_cft
(
	co_ix, it_ix, ref_dt, qty, cft_qty, ty	
)	
as				
select	ph.co_ix, pd.item_ix, ph.docdt, pd.qnty, pd.qnty_cft, 'B'					
from		min.df_item				it,	
			min.tr_purch			ph,
			min.tr_purch_detl		pd		
where		pd.purch_ix = ph.purch_ix	
and		pd.item_ix = it.item_ix		
and		it.item_type = 'C'

union all	

select	ih.co_ix, id.item_ix, ih.docdt, id.qnty * -1, id.qnty_cft * -1, 'C'					
from		min.df_item				it,	
			min.tr_issue			ih,
			min.tr_issue_detl		id		
where		id.issue_ix = ih.issue_ix	
and		id.item_ix = it.item_ix		
and		it.item_type = 'C'

;


grant all on min.vti_itld_cft to min_user	;	

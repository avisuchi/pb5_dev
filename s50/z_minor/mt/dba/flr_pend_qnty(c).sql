select (sum(fd.qnty) - max(dely.dely_qnty)) as stock_qnty,
		 max(fd.item_ix) as item_ix,
		 max(fd.narration) as color
from   min.tr_floor_detl fd
		 left outer join 
		 (select isnull(sum(qnty),0) as dely_qnty ,item_ix , narr
					 from min.tr_dely_detl
		 			
		  group by item_ix , narr) as dely on dely.item_ix = fd.item_ix and dely.narr = fd.narration
group by fd.item_ix , fd.narration ;
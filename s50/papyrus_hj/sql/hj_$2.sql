select	(tp.transport_title) as transport,	
			(ds.destination) as destination,	
			sum((id.no_of_bales * id.tare_wt) + id.qnty) as gross_wt,	
			sum(id.qnty) as net_wt			

from		min.df_transport		tp,	
			min.df_destination	ds,		
			min.tr_inv				ih,	
			min.tr_inv_detl		id		

where		(ih.inv_ix = id.inv_ix)		
and		(ih.transport_ix = tp.transport_ix)		
and		(ih.destination_ix = ds.destination_ix)		
and		(ih.ldg_type_no = '61')	
and		(ih.inv_dt >= date('2003/11/01'))		
and		(ih.inv_dt <= date('2003/11/30'))		

group by	tp.transport_title, ds.destination		

;
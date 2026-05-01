select	(id.product_descp) as product,	
			(ih.importer) as importer,	
			(id.be_dt) as be_dt,	
			(id.be_no) as be_no,	
			(id.n_wt) as n_wt,	
			(id.item_val) as item_val,	
			(id.port) as port,	
			(ih.iec_no) as iec_no,	
			(ih.pan_no) as pan_no,	
			(id.unit) as unit,	
			(ih.origin) as origin			

from		min.df_item			ih,		
			min.df_item_detl	id	

where		(ih.be_no = id.be_no)			

order by	1, 2, 3	

;	



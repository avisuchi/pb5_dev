select	(com.co_title) as co_title,	
			(asg.asset_gr_title) as asset_gr_title,	
			(ast.asset_title) as asset_title,	
			(ast.inv_no) as inv_no,	
			(ast.inv_dt) as inv_dt,	
			(ast.tot_amt) as tot_amt,	
			(chr.char_title) as char_title,	
			(chr.char_desc) as char_desc		

from		min.df_co				com,		
			min.df_asset_gr		asg,		
			min.df_asset			ast,		
			min.df_asset_char		chr	

where		(ast.co_ix = com.co_ix)
and		(ast.ca_asset_gr_ix = asg.asset_gr_ix)		
and		(ast.asset_ix = chr.asset_ix)		

;	



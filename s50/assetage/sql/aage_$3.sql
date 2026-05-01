select  	com.co_title,
			asg.asset_gr_title,	
			asg.asset_gr_categ,	
			ast.asset_cd,	
			ast.asset_title,	
			aac.ref_dt,	
			aac.ref_no,	
			ast.supplier,	
			ast.narr,	
			aac.add_amt,			
			aac.addcost_ix,
			asl.xfer_dt,	
			loc.location_title			
			
from		min.df_co						com,				
			min.df_asset_gr				asg,				
			min.df_asset					ast,	
			min.df_asset_addcost			aac,	
			min.df_location				loc,				
			(	select	al1.xfer_dt,
							al1.location_ix,	
							al1.asset_ix	
				from		min.df_asset_loc	al1
				where		(al1.xfer_dt = (	select	max(al2.xfer_dt)	
													from	 	min.df_asset_loc	al2		
													where		al2.asset_ix = al1.asset_ix	
												)	
							)
			)	asl					
				
where		(ast.co_ix = com.co_ix)
and		(ast.ca_asset_gr_ix = asg.asset_gr_ix)		
and		(ast.asset_ix = aac.asset_ix)		
and		(ast.asset_ix = asl.asset_ix)
and		(asl.location_ix = loc.location_ix)

order by 1, 3, 2, 5					

;


select	(asg.asset_gr_categ) as asset_gr_categ,   
         (asg.asset_gr_title) as asset_gr_title,   
         (ast.asset_cd) as asset_cd,   
         (ast.asset_title) as asset_title,   
			(ast.inv_no) as inv_no,   
         (ast.inv_dt) as inv_dt,   
         (ast.purch_dt) as purch_dt,   
         (ast.instal_dt) as instal_dt,   
         (ast.manufacturer) as manufacturer,   
         (ast.supplier) as supplier,   
         (ast.guarentee) as guarentee,   
         (ast.is_new) as is_new,   
         (ast.asset_ty) as asset_ty,   
         (ast.tot_amt) as total_amt,   
         (ast.narr) as ast_narr,   
         (asg.depr_method) as depr_method,   
         (asg.depr_rt) as depr_rt,   
         (asg.est_life) as est_life,   
         (loc.location_title) as location_title,   
         (loc.location_site) as location_site,   
         (acy.short_yr) as short_yr,   
         (asd.depr_amt) as depr_amt,   
         (asd.clo_wdv_amt) as clos_value,   
         (ast.asset_ix) as asset_ix,   
         (ast.co_ix) as co_ix,   
         (null) as sale_dt,   
         (0) as sale_amt,   
         (ash.acyear_ix) as acyear_ix,	 
			isnull((	select	sum(aac.add_amt)	   
				from		min.df_acyear				acy,   
							min.df_asset_addcost		aac	  
				where		(aac.ref_dt >= acy.from_dt) 
				and		(aac.ref_dt <= acy.to_dt)	
				and		(acy.acyear_ix = acy.acyear_ix) 
				and		(aac.asset_ix = ast.acyear_ix) 
 			), 0) as add_cost	

from		min.df_asset_gr		asg,	
			min.df_asset			ast	
         left outer join min.df_acyear				acy on ast.acyear_ix = acy.acyear_ix	 
         left outer join min.df_location			loc on ast.org_location_ix = loc.location_ix 
         left outer join min.tr_asset_depr_detl	asd on ast.asset_ix = asd.asset_ix		 
			left outer join min.tr_asset_depr		ash on asd.depr_ix = ash.depr_ix	
      	
where		( ast.ca_asset_gr_ix = asg.asset_gr_ix )	
and		( ast.co_ix = :arg_co_ix ) 
and		( asg.asset_gr_type = :arg_asset_gr_type ) 
and		( ast.ca_asset_gr_ix = :arg_asset_gr_ix or :arg_asset_gr_ix is null )	
and		( ast.asset_ix = :arg_asset_ix or :arg_asset_ix is null )	
and		( ast.org_location_ix = :arg_location_ix or :arg_location_ix is null )	
and 		( asg.asset_gr_categ = :arg_asset_gr_categ or :arg_asset_gr_categ is null )	
and		( loc.location_site = :arg_location_site or :arg_location_site is null )  

order by	location_site		asc,   
			asset_gr_title		asc,   
         asset_title			asc,   
         asset_ix				asc,   
         purch_dt				asc,
			acy.from_dt			asc	


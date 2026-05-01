select  	  max(min.df_ac.ac_title) as ac_title,
			  max(min.df_item.item_title) as item_title,
			  max(min.tr_inv_detl.narr) as narration,
			  max(min.df_item_ty.item_ty_title) as grade,
			  substr(max(min.tr_inv.inv_dt || min.tr_inv_detl.rate),11) as rate,
			  min(min.tr_inv.inv_dt) as as_on_date
			  
	 from   min.tr_inv,
			  min.tr_inv_detl ,
			  min.df_ac ,
			  min.df_item,
			  min.df_item_ty

	 where  min.tr_inv.inv_ix = min.tr_inv_detl.inv_ix and
			  min.tr_inv_detl.item_ix = min.df_item.item_ix and
			  min.tr_inv.dr_ac_ix = min.df_ac.ac_ix and 
			  min.tr_inv_detl.item_ty_ix = min.df_item_ty.item_ty_ix and
//			  (min.tr_inv.co_ix =  :arg_co_ix or :arg_co_ix is null) and
//			  (min.df_ac.ac_ix = :arg_cust_ix or :arg_cust_ix is null) and
//			  (min.df_item.item_ix = :arg_item_ix or :arg_item_ix is null) and
//			  (min.tr_inv_detl.narr = :arg_narr or :arg_narr is null) and
//			  (min.tr_inv.inv_dt >= :arg_fr_dt or :arg_fr_dt is null) and
//			  (min.tr_inv.inv_dt <= :arg_to_dt or :arg_to_dt is null)
			  substr(max(min.tr_inv.inv_dt || min.tr_inv_detl.rate),11) = 'A'
//
	 group  by min.df_ac.ac_ix , min.df_item.item_ix, min.tr_inv_detl.narr,min.df_item_ty.item_ty_ix;

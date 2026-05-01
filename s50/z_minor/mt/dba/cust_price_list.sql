	select  max(min.tr_inv.inv_dt),
			  substr(max(min.tr_inv.inv_dt || min.tr_inv_detl.rate),11),
			  max(min.df_item.item_cd),
			  max(min.df_item_ty.item_ty_title),
			  max(min.tr_inv_detl.narr)
	 from   min.tr_inv,
			  min.tr_inv_detl ,
			  min.df_ac ,
			  min.df_item,
			  min.df_item_ty
	 where  min.tr_inv.inv_ix = min.tr_inv_detl.inv_ix and
			  min.tr_inv_detl.item_ix = min.df_item.item_ix and
			  min.tr_inv.dr_ac_ix = min.df_ac.ac_ix and 
			  min.tr_inv_detl.item_ty_ix = min.df_item_ty.item_ty_ix and
			  min.tr_inv.dr_ac_ix = 100007722 and
			  min.tr_inv_detl.item_ix = 100026005 
			 // min.tr_inv_detl.item_ty_ix = 100025723 and
			  //min.tr_inv_detl.narr = 'BLACK' 
	 group  by min.df_ac.ac_ix , min.df_item.item_ix,min.tr_inv_detl.narr, min.df_item_ty.item_ty_ix;
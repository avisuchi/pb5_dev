update min.tr_itrn_color ic,min.tr_itrn it,min.df_color cl
	 set ic.color_ix = cl.color_ix
where
			ic.itrn_ix = it.itrn_ix and
			it.base_ix = cl.base_ix and
			ic.slno = cl.slno ;
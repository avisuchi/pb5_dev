select	decode(cur_tab.model_title,null,prv_tab.model_title,cur_tab.model_title) model,
			decode(cur_tab.area_title,null,prv_tab.area_title,cur_tab.area_title) area,
			decode(cur_tab.area_cd,null,prv_tab.area_cd,cur_tab.area_cd) area_cd,
			cur_tab.qnty cqnty,
			prv_tab.qnty pqnty,
			cur_tab.cu_amount,
			prv_tab.pr_amount
 from	   (select	mo.model_title,
						ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) mod_area_ix,
						sum(vh.qnty)  qnty,
						sum(vh.bill_value - vh.body_amt) cu_amount
		     from	min.df_gnb_model mo,
						min.df_gnb_area ar,
						min.df_gnb_vcust cu,
						min.tr_gnb_v_vhbl vh
           where	vh.doc_type in ('D','S') and
						vh.co_ix = nvl(:arg_co_ix,vh.co_ix) and
						vh.mf_ix = nvl(:arg_mf_ix,vh.mf_ix) and
						vh.doc_dt >= nvl(:arg_fr_date,vh.doc_dt) and
						vh.doc_dt <= nvl(:arg_to_date,vh.doc_dt) and
						vh.model_ix = nvl(:arg_model_ix,vh.model_ix) and
						mo.model_ix(+) = vh.model_ix and
						cu.vcust_ix(+) = vh.vcust_ix and
						(cu.area_ix = :arg_area_ix or 
						:arg_area_ix is null) and
						ar.area_ix(+) = cu.area_ix
			Group by mo.model_title,
	  			   	ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) 
						) cur_tab,
			(select	mo.model_title,
						ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) mod_area_ix,
						sum(vh.qnty)  qnty,
						sum(vh.bill_value - vh.body_amt) pr_amount
		     from	min.df_gnb_model mo,
						min.df_gnb_area ar,
						min.df_gnb_vcust cu,
						min.tr_gnb_v_vhbl vh
           where	vh.doc_type in ('D','S') and
						vh.co_ix = nvl(:arg_co_ix,vh.co_ix) and
						vh.mf_ix = nvl(:arg_mf_ix,vh.mf_ix) and
						vh.doc_dt >= nvl(:arg_prev_fr_date,vh.doc_dt) and
						vh.doc_dt <= nvl(:arg_prev_to_date,vh.doc_dt) and
						vh.model_ix = nvl(:arg_model_ix,vh.model_ix) and
						mo.model_ix(+) = vh.model_ix and
						cu.vcust_ix(+) = vh.vcust_ix and
						(cu.area_ix = :arg_area_ix or 
						:arg_area_ix is null) and
						ar.area_ix(+) = cu.area_ix
			Group by mo.model_title,
	  			   	ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) 
						) prv_tab
 where cur_tab.mod_area_ix = prv_tab.mod_area_ix(+)
 
 union 

 select	decode(cur_tab.model_title,null,prv_tab.model_title,cur_tab.model_title) model,
			decode(cur_tab.area_title,null,prv_tab.area_title,cur_tab.area_title) area,
			decode(cur_tab.area_cd,null,prv_tab.area_cd,cur_tab.area_cd) area_cd,
			cur_tab.qnty cqnty,
			prv_tab.qnty pqnty,
			cur_tab.cu_amount,
			prv_tab.pr_amount
 from	   (select	mo.model_title,
						ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) mod_area_ix,
						sum(vh.qnty)  qnty,
						sum(vh.bill_value - vh.body_amt) cu_amount
		     from	min.df_gnb_model mo,
						min.df_gnb_area ar,
						min.df_gnb_vcust cu,
						min.tr_gnb_v_vhbl vh
           where	vh.doc_type in ('D','S') and
						vh.co_ix = nvl(:arg_co_ix,vh.co_ix) and
						vh.mf_ix = nvl(:arg_mf_ix,vh.mf_ix) and
						vh.doc_dt >= nvl(:arg_fr_date,vh.doc_dt) and
						vh.doc_dt <= nvl(:arg_to_date,vh.doc_dt) and
						vh.model_ix = nvl(:arg_model_ix,vh.model_ix) and
						mo.model_ix(+) = vh.model_ix and
						cu.vcust_ix(+) = vh.vcust_ix and
						(cu.area_ix = :arg_area_ix or 
						:arg_area_ix is null) and
						ar.area_ix(+) = cu.area_ix
			Group by mo.model_title,
	  			   	ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) 
						) cur_tab,
			(select	mo.model_title,
						ar.area_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) mod_area_ix,
						sum(vh.qnty)  qnty,
						sum(vh.bill_value - vh.body_amt) pr_amount
		     from	min.df_gnb_model mo,
						min.df_gnb_area ar,
						min.df_gnb_vcust cu,
						min.tr_gnb_v_vhbl vh
           where	vh.doc_type in ('D','S') and
						vh.co_ix = nvl(:arg_co_ix,vh.co_ix) and
						vh.mf_ix = nvl(:arg_mf_ix,vh.mf_ix) and
						vh.doc_dt >= nvl(:arg_prev_fr_date,vh.doc_dt) and
						vh.doc_dt <= nvl(:arg_prev_to_date,vh.doc_dt) and
						vh.model_ix = nvl(:arg_model_ix,vh.model_ix) and
						mo.model_ix(+) = vh.model_ix and
						cu.vcust_ix(+) = vh.vcust_ix and
						(cu.area_ix = :arg_area_ix or 
						:arg_area_ix is null) and
						ar.area_ix(+) = cu.area_ix
			Group by ar.area_title,
						mo.model_title,
						ar.area_cd,
						to_char(mo.model_ix)||';'||to_char(ar.area_ix) 
						) prv_tab
 where 		cur_tab.mod_area_ix(+) = prv_tab.mod_area_ix
 order by 	2, 1
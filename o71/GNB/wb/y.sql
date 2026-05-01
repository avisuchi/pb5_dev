//update min.tr_fa_detl set 
//	orig_adj_id = adj_id
//	where fa_detl_ix in 
		(select fa_date, ref_no, fd.amt, fa.min_mid
		from	min.tr_fa fa, min.tr_fa_detl fd, min.tr_fa_detl fo
		where fa.fa_ix = fd.fa_ix
		and	fd.adj_id = fo.orig_adj_id(+)
		and 	fo.orig_adj_id is null
		and	fd.adj_id > 0);
//	and 	fa.min_mid = 'd_tr_fa_1';
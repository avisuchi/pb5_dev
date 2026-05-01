select  ref_no, fa_date,adj_id from min.tr_fa_Detl,min.tr_fa
where 	( adj_id is null or adj_id = 0)
	and	min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix
	and	min.tr_fa.min_mid = 'd_tr_inv_1'
	and	slno = 1;


//update min.tr_fa_detl
//set adj_id = 502000003854 + number(*)
//from 		min.tr_fa_Detl,min.tr_fa
//where 	min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix
//	and	( adj_id is null or adj_id = 0)
//	and	min.tr_fa.min_mid = 'd_tr_inv_1'
//	and	slno = 1
//;
//
//select 	max(adj_id)
//					from 		min.tr_fa_Detl,min.tr_fa
//					where 	min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix
//						and	min.tr_fa.min_mid = 'd_tr_inv_1'
//						and	slno = 1;
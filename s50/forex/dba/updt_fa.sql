//update min.tr_fa_detl,min.tr_sale set orig_adj_id = sale_ix where
//
//min.tr_fa_detl.fa_ix = min.tr_sale.fa_ix and min.tr_fa_detl.slno = 1;

//select count(*) from min.tr_fa_detl fd 
//where exists
//(select null from min.tr_fa_detl fd2 
//	where fd.adj_id = fd2.adj_id and fd2.orig_adj_id is not null)
//and fd.orig_adj_id is null;
	
//select count(*) from min.tr_fa_detl fd,		
//			(select fd2.adj_id from min.tr_fa_detl fd2 , min.tr_sale s
//				where adj_id is not null and
//						s.fa_ix = fd2.fa_ix
//				group by adj_id) fa_adj
//
//where fd.adj_id = fa_adj.adj_id;

//select fd.adj_id,fa_adj.sale_ix from min.tr_fa_detl fd,		
//			(select fd2.adj_id,max(s.sale_ix) sale_ix from min.tr_fa_detl fd2 , min.tr_sale s
//				where adj_id is not null and
//						s.fa_ix = fd2.fa_ix
//				group by adj_id) fa_adj
//
//where fd.adj_id = fa_adj.adj_id
//order by 1;

//update min.tr_fa_detl,min.tr_sale set min.tr_sale.adj_ix = min.tr_fa_detl.adj_id where
//
//min.tr_fa_detl.fa_ix = min.tr_sale.fa_ix and min.tr_fa_detl.slno = 1;

//select count(*) from min.tr_fa_detl,min.tr_sale  where
//
//min.tr_fa_detl.adj_id = min.tr_sale.adj_ix ;

//update min.tr_fa_detl,min.tr_sale set adj_id = sale_ix where
//
//min.tr_fa_detl.adj_id = min.tr_sale.adj_ix ;

update min.tr_sale set pymnt_mode = 'Y';



////d_tr_inv_1
//
//select	*	 
//from		min.tr_fa		fh	
//where		(fh.min_mid = 'd_tr_inv_1')	
//and		not exists	(	select	null
//								from		min.tr_inv		ih	
//								where		(fh.fa_ix = ih.fa_ix)	
//							)		
//
//;


////d_tr_purch_1
//
//select	*	 
//from		min.tr_fa		fh	
//where		(fh.min_mid = 'd_tr_purch_1')	
//and		not exists	(	select	null
//								from		min.tr_purch		ih	
//								where		(fh.fa_ix = ih.fa_ix)	
//							)		
//
//;


////d_tr_crnt_1
//
//select	*	 
//from		min.tr_fa		fh	
//where		(fh.min_mid = 'd_tr_crnt_1')	
//and		not exists	(	select	null
//								from		min.tr_crnt		ih	
//								where		(fh.fa_ix = ih.fa_ix)	
//							)		
//
//;


////d_tr_drnt_1
//
//select	*	 
//from		min.tr_fa		fh	
//where		(fh.min_mid = 'd_tr_drnt_1')	
//and		not exists	(	select	null
//								from		min.tr_drnt		ih	
//								where		(fh.fa_ix = ih.fa_ix)	
//							)		
//
//;


//select	min_mid	
//from		min.tr_fa		fh	
//group by	min_mid		
//;




////commit	;



//delete	
//from		min.tr_tds_certi			
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'F')		
//and		(tds.deis_ix is not null)		
//and		not exists	(	select	null	
//								from		min.tr_deis		d	
//								where		d.deis_ix = tds.deis_ix	
//							)		
//		
//;


//delete	
//from		min.tr_tds_certi			
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'F')		
//and		(tds.pabl_ix is not null)		
//and		not exists	(	select	null	
//								from		min.tr_pabl		p	
//								where		p.pabl_ix = tds.pabl_ix	
//							)		
//		
//;


//delete	
//from		min.tr_tds_certi			
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'V')		
//and		(tds.fa_ix is not null)		
//and		not exists	(	select	null	
//								from		min.tr_fa		f	
//								where		f.fa_ix = tds.fa_ix	
//							)		
//		
//;


//delete	
//from		min.tr_tds_certi			
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'V')		
//and		(tds.fa_detl_ix is not null)		
//and		not exists	(	select	null	
//								from		min.tr_fa_detl		f	
//								where		f.fa_detl_ix = tds.fa_detl_ix	
//							)		
//		
//;


//select	*	
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'V')		
//and		(tds.fa_ix is not null)		
//and		exists	(	select	null	
//								from		min.tr_fa		f	
//								where		f.fa_ix = tds.fa_ix	
//							)		
//		
//;


//select	count(*)
//from		min.tr_tds_certi		tds,	
//where		(tds.tds_type = 'F')		
//		
//;
//

select	*	
from		min.tr_tds_certi		tds,	
where		(tds.tds_type = 'F')		
and		(tds.deis_ix is not null)		
and		exists	(	select	null	
								from		min.tr_deis		d	
								where		d.deis_ix = tds.deis_ix	
							)		
		
;


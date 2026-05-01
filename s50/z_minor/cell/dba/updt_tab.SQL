update	min.tr_idno_issu, min.ti_itld 
set		tr_idno_issu.co_ix = ti_itld.co_ix
where		tr_idno_issu.grandparent_ix = :ld_gix
and		tr_idno_issu.itld_ix = ti_itld.itld_ix	
;

commit	;


//update	min.tr_idno_rcpt, min.ti_itld 
//set		tr_idno_rcpt.co_ix = ti_itld.co_ix
//where		tr_idno_rcpt.grandparent_ix = :ld_gix
//and		tr_idno_rcpt.itld_ix = ti_itld.itld_ix	
//;
//
//commit	;


////====================================
//
//
//update	min.tr_idno_rcpt,	min.tr_purch_detl	
//set		min.tr_idno_rcpt.grandparent_ix = min.tr_purch_detl.purch_ix	
//where		min.tr_idno_rcpt.parent_ix = min.tr_purch_detl.purch_detl_ix	
//;
//
//commit	;
//
//
//update	min.tr_idno_issu,	min.tr_inv_detl	
//set		min.tr_idno_issu.grandparent_ix = min.tr_inv_detl.inv_ix	
//where		min.tr_idno_issu.parent_ix = min.tr_inv_detl.inv_detl_ix	
//;
//
//commit	;
//
//
//
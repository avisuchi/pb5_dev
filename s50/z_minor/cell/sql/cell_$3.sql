select	(ph.docno) as docno,	
			(ph.docdt) as docdt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(ir.item_idno) as idno,		
			('Purchase') as doc_ty,				
			(1) as ord					
from		min.df_ac				ac,	
			min.df_item				it,	
			min.tr_purch			ph,	
			min.tr_purch_detl		pd,
			min.tr_idno_rcpt		ir			
where		(ph.ac_ix = ac.ac_ix)	
and		(ph.purch_ix = pd.purch_ix)		
and		(pd.purch_detl_ix = ir.parent_ix)	
and		(pd.item_ix = it.item_ix)	
and		(ph.co_ix = :arg_co_ix)	
and		(ph.docdt <= date(:arg_date))	
and		(ir.item_idno = :arg_idno)		

union all	

select	(ch.chal_no) as docno,	
			(ch.chal_dt) as docdt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(cd.item_idno) as idno,
			('Approval Sale') as doc_ty,	
			(2) as ord					
from		min.df_ac				ac,	
			min.df_item				it,	
			min.tr_chal				ch,	
			min.tr_chal_detl		cd			
where		(ch.ac_ix = ac.ac_ix)	
and		(ch.chal_ix = cd.chal_ix)		
and		(cd.item_ix = it.item_ix)	
and		(ch.min_mid = 'd_tr_chal_1')		
and		(ch.co_ix = :arg_co_ix)	
and		(ch.chal_dt <= date(:arg_date))	
and		(cd.item_idno = :arg_idno)		

union all	

select	(ch.chal_no) as docno,	
			(ch.chal_dt) as docdt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(cd.item_idno) as idno,
			('Approval Return') as doc_ty,	
			(3) as ord					
from		min.df_ac				ac,	
			min.df_item				it,	
			min.tr_chal				ch,	
			min.tr_chal_detl		cd			
where		(ch.ac_ix = ac.ac_ix)	
and		(ch.chal_ix = cd.chal_ix)		
and		(cd.item_ix = it.item_ix)	
and		(ch.min_mid = 'd_tr_chal_ret_1')		
and		(ch.co_ix = :arg_co_ix)	
and		(ch.chal_dt <= date(:arg_date))	
and		(cd.item_idno = :arg_idno)		

union all	

select	(ih.inv_no) as docno,	
			(ih.inv_dt) as docdt,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(it.item_cd) as item_cd,	
			(it.item_title) as item_title,	
			(it.item_uom) as item_uom,	
			(ir.item_idno) as idno,
			('Sale') as doc_ty,				
			(4) as ord					
from		min.df_ac				ac,	
			min.df_item				it,	
			min.tr_inv				ih,	
			min.tr_inv_detl		id,
			min.tr_idno_rcpt		ir,			
			min.tr_idno_issu		ii			
where		(ih.dr_ac_ix = ac.ac_ix)	
and		(ih.inv_ix = id.inv_ix)		
and		(id.inv_detl_ix = ii.parent_ix)	
and		(id.item_ix = it.item_ix)	
and		(ii.idno_rcpt_ix = ir.idno_rcpt_ix)	
and		(ih.co_ix = :arg_co_ix)	
and		(ih.inv_dt <= date(:arg_date))	
and		(ir.item_idno = :arg_idno)		


;	
 		
			
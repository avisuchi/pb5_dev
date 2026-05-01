select	(cq.chq_ix) as chq_ix,   
			(cq.docdt) as docdt,   
         (cq.chq_no) as chq_no,   
			(cq.chq_dt) as chq_dt,   
			(cq.amt) as amt,   
			(cq.drcr) as drcr,   
			(cq.party_title) as party_title,   
			(cq.dely_yn) as dely_yn,   
			(cq.dely_to_emp_ix) as dely_to_emp_ix		  

from		min.tr_chq		cq		

where		(cq.doc_ty = 'F')			
and		(cq.co_ix = :arg_co_ix or :arg_co_ix is null)		
and		(cq.bank_ac_ix = :arg_bank_ac_ix or :arg_bank_ac_ix is null)		
and		(cq.docdt >= date(:arg_fr_date) or :arg_fr_date is null)
and		(cq.docdt <= date(:arg_to_date) or :arg_to_date is null)	
and		(cq.for_br_ho = :arg_for_br_ho)


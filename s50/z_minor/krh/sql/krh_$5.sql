select	(co.co_title) as co_title,		
			(co.co_addr) as co_addr,		
			(rq.docno) as docno,
			(rq.docdt) as docdt,
         (rq.party_title) as party_title,   
         (rq.party_addr) as party_addr,  	
			(rq.our_ref) as our_ref,   
         (rq.your_ref) as your_ref,   
         (rq.amt_type) as amt_type,   
         (rq.narr) as narr,   
         (rq.notes) as notes,   
         (rq.amt) as amt		   

from		min.df_co		co,	
			min.tr_req  	rq		

where		(rq.co_ix = co.co_ix)	
and		(rq.req_ix = :arg_req_ix)    	

;

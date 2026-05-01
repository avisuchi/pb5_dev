select	(ag.agrmnt_ix) as agr_ix,	
			(ag.agrmnt_no) as agr_no,	
			(ag.agrmnt_dt) as agr_dt,	
			(cu.cust_ix) as cust_ix,
			(cu.cust_cd) as cust_cd,
			(cu.cust_title) as cust_title,
			(cu.offi_addr) as cust_addr,
			(ac.brok_amt) as brok_amt		
			
from		min.tr_agrmnt				ag	
			left outer join	min.df_cust	cu	on	ag.intr_cust_ix = cu.cust_ix,	
			(	select	(fa.agrmnt_ix) as agr_ix,	
							sum(fa.amt) as brok_amt			
				from		min.tr_fa_detl  		fa,	
							min.df_aclist_detl	al	   
				where		(fa.ac_ix = al.ac_ix)	
				and		(al.aclist_name = 'HP_BROKERAGE')	
				and		(fa.agrmnt_ix is not null)	
				group by	fa.agrmnt_ix	
			) ac	         

where		(ag.agrmnt_ix = ac.agr_ix)	

;	


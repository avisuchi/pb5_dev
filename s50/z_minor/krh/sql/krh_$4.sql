//	//		Employee wise Expenses Statement		//	//	

select	(em.emp_cd) as emp_cd,	
			(em.emp_title) as emp_title,	
			(ac.ac_cd) as ac_cd,	
			(ac.ac_title) as ac_title,	
			(ph.docdt) as dt,	
			(pd.amt) as amt	
   
from		min.df_ac				ac,	
			min.df_emp				em,	
			min.tr_petty			ph,	
			min.tr_petty_detl		pd	

where		(ph.petty_ix = pd.petty_ix)	
and		(pd.emp_ix = em.emp_ix)	
and		(pd.ac_ix = ac.ac_ix)	
and		(ac.ac_type = 'L')	
and		(ph.docdt >= date('2002/09/01'))		
and		(ph.docdt <= date('2002/11/30'))		

order by	2, 3, 4, 5		

;



select	(1) as pos,
			('') as pos_desc,
			('OPENING BALANCE') as narr,
			date(null) as dt,
			-sum(pd.amt) as amt		

from		min.df_ac				ch,	
			min.tr_petty			ph,	
			min.tr_petty_detl		pd	

where		(ph.petty_ix = pd.petty_ix)	
and		(ph.cash_ac_ix = ch.ac_ix)	
and		(ph.docdt < date('2002/11/01'))	

group by ph.cash_ac_ix		

union all	

select	(2) as pos,
			('ADD : ') as pos_desc,
			(pd.cq_no) as narr,
			(pd.cq_dt) as dt,
			-(pd.amt) as amt		

from		min.df_ac				ac,	
			min.df_ac				ch,	
			min.tr_petty			ph,	
			min.tr_petty_detl		pd	

where		(ph.petty_ix = pd.petty_ix)	
and		(ph.cash_ac_ix = ch.ac_ix)	
and		(pd.ac_ix = ac.ac_ix)	
and		(ac.ac_type = 'B')		
and		(ph.docdt >= date('2002/11/01'))	
and		(ph.docdt <= date('2002/11/30'))	

union all	

select	(3) as pos,
			('LESS :') as pos_desc,
			('Expenses as per statement enclosed herewith') as narr,
			date(null) as dt,
			-sum(pd.amt) as amt		

from		min.df_ac				ac,	
			min.df_ac				ch,	
			min.tr_petty			ph,	
			min.tr_petty_detl		pd	

where		(ph.petty_ix = pd.petty_ix)	
and		(ph.cash_ac_ix = ch.ac_ix)	
and		(pd.ac_ix = ac.ac_ix)	
and		(ac.ac_type = 'L')		
and		(ph.docdt >= date('2002/11/01'))	
and		(ph.docdt <= date('2002/11/30'))	

group by ph.cash_ac_ix		

;	






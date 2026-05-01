select	(tk.co_ix) as co_ix,
			(fc.city_ix) as fr_city_ix,
			(fc.city_cd) as fr_city_cd,
			(fc.city_title) as fr_city_title,
			(tk.tkt_dt) as tkt_dt,	
			(tk.fare_amt) as fare_amt,		
			(tk.veh_cr) as veh_cr_amt,		
			(tk.br_comm) as br_inc_amt,		
			(tk.tkt_ix) as tkt_ix		

from		min.df_route	ru,	
			min.df_city		fc,	
			min.tr_tkt		tk	

where		(tk.route_ix = ru.route_ix)	
and		(tk.psn_fr_city_ix = fc.city_ix)	

order by	fr_city_title, tkt_dt	 	
;	

						
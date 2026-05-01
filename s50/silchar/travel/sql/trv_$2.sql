select	(tk.canc_dt) as canc_dt,	
			(tk.canc_no) as canc_no,	
			(tp.trip_id) as trip_id,	
			(ru.route_title) as route,	
			(tk.journey_dt) as journey_dt,	
			(tk.departure_time) as dep_time,	
			(vt.veh_ty_title) as veh_ty,	
			(vh.veh_title) as veh,	
			(tk.seat_no) as seat_no,		
			(tk.tkt_no) as tkt_no,	
			(tk.psn_title) as psn_title,	
			(tk.psn_age) as psn_age,	
			(tk.psn_addr) as psn_addr,	
			(tk.fare_amt) as fare_amt,		
			(tk.canc_rate) as canc_rt,		
			(tk.canc_chrg) as canc_chrg,		
			(tk.refund_amt) as refund_amt,		
			(tk.tkt_ix) as tkt_ix		

from		min.df_route	ru,	
			min.tr_trip		tp,	
			min.tr_tkt		tk	
			left outer join	min.df_veh		vh	on	tk.veh_ix = vh.veh_ix	
			left outer join	min.df_veh_ty	vt	on	tk.veh_ty_ix = vt.veh_ty_ix	

where		(tk.trip_ix = tp.trip_ix)	
and		(tk.route_ix = ru.route_ix)	
and		(tk.canc_yn = 'Y')	

order by	canc_dt, canc_no, trip_id		 	

;	

		
select	(tk.tkt_dt) as tkt_dt,	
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
			(fc.city_title) as fr_city,
			(tc.city_title) as to_city,
			(tk.fare_amt) as fare_amt,		
			(tk.tkt_ix) as tkt_ix		

from		min.df_route	ru,	
			min.df_city		fc,	
			min.df_city		tc,	
			min.tr_trip		tp,	
			min.tr_tkt		tk	
			left outer join	min.df_veh		vh	on	tk.veh_ix = vh.veh_ix	
			left outer join	min.df_veh_ty	vt	on	tk.veh_ty_ix = vt.veh_ty_ix	

where		(tk.trip_ix = tp.trip_ix)	
and		(tk.route_ix = ru.route_ix)	
and		(tk.psn_fr_city_ix = fc.city_ix)	
and		(tk.psn_to_city_ix = tc.city_ix)		

order by	tkt_dt, trip_id, seat_no, tkt_no	 	
;	

						
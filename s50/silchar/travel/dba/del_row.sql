delete
from		min.tr_tkt	
from		min.tr_tkt,			
			min.tr_trip	
where		(min.tr_trip.trip_ix = min.tr_tkt.trip_ix)	
and		(min.tr_trip.trip_id = '10001')	
;

delete
from		min.tr_trip	
where		(min.tr_trip.trip_id = '10001')	
;


delete
from		min.tr_tkt	
from		min.tr_tkt,			
			min.tr_trip	
where		(min.tr_trip.trip_ix = min.tr_tkt.trip_ix)	
and		(min.tr_trip.trip_id = '10002')	
;

delete
from		min.tr_trip	
where		(min.tr_trip.trip_id = '10002')	
;


delete
from		min.tr_tkt	
from		min.tr_tkt,			
			min.tr_trip	
where		(min.tr_trip.trip_ix = min.tr_tkt.trip_ix)	
and		(min.tr_trip.trip_id = '10003')	
;

delete
from		min.tr_trip	
where		(min.tr_trip.trip_id = '10003')	
;


delete
from		min.tr_tkt	
from		min.tr_tkt,			
			min.tr_trip	
where		(min.tr_trip.trip_ix = min.tr_tkt.trip_ix)	
and		(min.tr_trip.trip_id = '10004')	
;

delete
from		min.tr_trip	
where		(min.tr_trip.trip_id = '10004')	
;


commit	;	


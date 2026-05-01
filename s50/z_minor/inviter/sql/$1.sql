select	(iv.pre_fix) as salute,   
         (iv.name_prn) as name_prn,
         (trim(salute)||' '||trim(name_prn)) as inv_name,
			(iv.address) as addr,   
			(iv.city) as city,   
			(iv.country) as country,   
			(iv.pin_cd) as pin_cd,   
			(iv.tel_no_o) as tel_o,   
			(iv.tel_no_r) as tel_r,   
			(iv.tel_no_m) as tel_m,
			(trim(addr)||', '||trim(city)||', '||trim(country)||', '||trim(pin_cd)) as inv_addr,    
			(ev.event_title) as event_name,	
			('#') as mark		
     
from		min.df_event			ev,	     
			min.df_inviter			iv,		
			min.tr_event_invite	ei		
             
where		(ei.event_ix = ev.event_ix)		
and		(ei.inviter_ix = iv.inviter_ix)	
//and		(ei.event_ix = :arg_event_ix or :arg_event_ix is null)		
//and		(ei.inviter_ix = :arg_inviter_ix or :arg_inviter_ix is null) 

order by	2	


;
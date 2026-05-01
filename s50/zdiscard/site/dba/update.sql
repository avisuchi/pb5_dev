

update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.fa_date = min.tr_fa.fa_date	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.fa_date is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.ref_no = min.tr_fa.ref_no	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.ref_no is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.co_ix = min.tr_fa.co_ix	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.co_ix is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.pb_ix = min.tr_fa.pb_ix	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.pb_ix is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.acyear_ix = min.tr_fa.acyear_ix	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.acyear_ix is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.equip_ix = min.tr_fa.equip_ix	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.equip_ix is null			
;	

commit ;


update 		min.tr_fa_detl, min.tr_fa		
set			min.tr_fa_detl.act_ix = min.tr_fa.act_ix	
where			min.tr_fa_detl.fa_ix = min.tr_fa.fa_ix	
and			min.tr_fa_detl.act_ix is null			
;	

commit ;


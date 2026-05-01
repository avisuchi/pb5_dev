update	min.tr_agrmnt	
set		no_of_instl	= (select	count(*)	
								from		min.tr_agrmnt_detl	
								where		inex_ty = 'H'	
								and		min.tr_agrmnt.agrmnt_ix = min.tr_agrmnt_detl.agrmnt_ix	
								group by agrmnt_ix )	
where		no_of_instl = 1	
;
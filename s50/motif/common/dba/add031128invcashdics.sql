alter table min.tr_inv add(cash_disc_rt numeric (10,2),
								   cash_disc_amt numeric (10,2)); 		

update min.tr_inv 
set cash_disc_rt = 0
;

update min.tr_inv 
set cash_disc_amt = 0

;

commit ;

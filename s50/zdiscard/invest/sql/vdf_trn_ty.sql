drop view	min.vdf_trn_ty	;

create view 	min.vdf_trn_ty
(
	trn_ty_cd, trn_ty_title, trn_ty_ord	
)	
as				

select	'R', 'Purchase', '10'	
from		dummy

union all	

select	'B', 'Bonus', '20'	
from		dummy

union all	

select	'G', 'Rights', '30'	
from		dummy

union all	

select	'D', 'Dividend', '40'	
from		dummy

union all	

select	'I', 'Sale', '50'	
from		dummy

;

grant all on min.vdf_trn_ty to min_user	;	

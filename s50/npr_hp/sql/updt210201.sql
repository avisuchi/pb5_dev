select count(*) ,min_mid
from min.tr_fa
group by min_mid 
;

//update min.tr_fa
//set min_mid = 'd_tr_hpfa_1'
//where min_mid = 'd_tr_fa_1'
//;
//commit ;
//
//
//select tr_fa_detl.narration, tr_cons.bill_narr,min.tr_cons.bill_fa_dt
//from min.tr_fa_detl,min.tr_cons
//where min.tr_fa_detl.fa_ix = min.tr_cons.fa_ix
//and 	min.tr_fa_detl.ac_ix = min.tr_cons.income_ac_ix
//and bill_dt >= date('2000-06-01')
//and bill_dt <= date('2000-06-01');


update min.tr_fa_detl
set narration = tr_cons.bill_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.fa_ix
and 	min.tr_fa_detl.ac_ix = min.tr_cons.income_ac_ix
;

update min.tr_fa_detl
set narration = tr_cons.bill_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.fa_ix
and 	min.tr_fa_detl.ac_ix = min.tr_cons.consignor_ac_ix
;

update min.tr_fa_detl
set narration = tr_cons.frght_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.frght_fa_ix
and 	min.tr_fa_detl.ac_ix = min.tr_cons.frght_ac_ix
;

update min.tr_fa_detl
set narration = tr_cons.frght_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.frght_fa_ix
and 	min.tr_fa_detl.ac_ix = min.tr_cons.agt_ac_ix
;

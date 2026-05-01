update min.tr_fa_detl
set narration = tr_cons.bill_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.fa_ix
and 	min.tr_fa_detl.ac_ix = 100002615
and	tr_cons.chrg_bons_pnlty_amt <> 0
and	bill_fa_dt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_cons.bill_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.fa_ix
and 	min.tr_fa_detl.ac_ix = 100002617
and	tr_cons.chrg_bons_pnlty_amt <> 0
and	bill_fa_dt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_cons.frght_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.frght_fa_ix
and 	min.tr_fa_detl.ac_ix = 100002808
and	bill_fa_dt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_cons.frght_narr
from min.tr_cons
where min.tr_fa_detl.fa_ix = min.tr_cons.frght_fa_ix
and 	min.tr_fa_detl.ac_ix = 100002809
and	bill_fa_dt >= ('2000-04-01')
;

////////////////////////////////////////////////////////

update min.tr_fa_detl
set narration = tr_pmnt_adv_detl.agt_narr
from min.tr_pmnt_adv_detl,min.tr_pmnt_adv
where min.tr_fa_detl.fa_ix = min.tr_pmnt_adv.fa_ix
and	min.tr_pmnt_adv.pmnt_adv_ix = min.tr_pmnt_adv_detl.pmnt_adv_ix
and 	min.tr_fa_detl.ac_ix = othr_ded_ac_ix
and	docdt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_pmnt_adv.tds_narr
from min.tr_pmnt_adv
where min.tr_fa_detl.fa_ix = min.tr_pmnt_adv.fa_ix
and 	min.tr_fa_detl.ac_ix = 100002808
and	docdt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_pmnt_adv.narration
from min.tr_pmnt_adv
where min.tr_fa_detl.fa_ix = min.tr_pmnt_adv.fa_ix
and 	min.tr_fa_detl.ac_ix = 100002664
and	docdt >= ('2000-04-01')
;

update min.tr_fa_detl
set narration = tr_pmnt_adv.narration
from min.tr_pmnt_adv
where min.tr_fa_detl.fa_ix = min.tr_pmnt_adv.fa_ix
and 	min.tr_fa_detl.ac_ix = 100002617
and	docdt >= ('2000-04-01')
;

delete  from  min.tr_surdr_detl
from min.tr_surdr_detl sd, min.tr_surdr sa
where sd.surdr_ix = sa.surdr_ix
and sa.docdt <= date('2004-03-30');

delete  from min.tr_surdr 
where docdt <= date('2004-03-30');


delete  from  min.tr_remit_detl
from min.tr_remit_detl sd, min.tr_remit sa
where sd.remit_ix = sa.remit_ix
and sa.docdt <= date('2004-03-30');

delete  from min.tr_remit
where docdt <= date('2004-03-30');


delete  from  min.tr_sale_detl
from min.tr_sale_detl sd, min.tr_sale sa
where sd.sale_ix = sa.sale_ix
and sa.docdt <= date('2004-03-30');

delete  from min.tr_sale
where docdt <= date('2004-03-30');

delete  from  min.tr_purch_detl
from min.tr_purch_detl sd, min.tr_purch sa
where sd.purch_ix = sa.purch_ix
and sa.docdt <= date('2004-03-30');

delete  from min.tr_purch
where docdt <= date('2004-03-30');


delete  from  min.tr_fa_detl
from min.tr_fa_detl sd, min.tr_fa sa
where sd.fa_ix = sa.fa_ix
and sa.fa_date <= date('2004-03-30');

delete  from min.tr_fa
where fa_date <= date('2004-03-30');

truncate table min.ti_cn_value ;


commit ;
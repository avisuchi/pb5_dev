delete from min.tr_rcpt_detl
from min.tr_rcpt_detl d,min.tr_rcpt r
where d.rcpt_ix = r.rcpt_ix
and rcpt_dt <= '2008-03-31' ;

delete from min.tr_rcpt_chq_detl
from min.tr_rcpt_chq_detl d,min.tr_rcpt r
where d.rcpt_ix = r.rcpt_ix
and rcpt_dt <= '2008-03-31' ;

delete from min.tr_rcpt
where rcpt_dt <= '2008-03-31' ;

commit ;

delete from min.tr_pymt_detl
from min.tr_pymt_detl d,min.tr_pymt r
where d.pymt_ix = r.pymt_ix
and pymt_dt <= '2008-03-31' ;

delete from min.tr_pymt_chq_detl
from min.tr_pymt_chq_detl d,min.tr_pymt r
where d.pymt_ix = r.pymt_ix
and pymt_dt <= '2008-03-31' ;

delete from min.tr_pymt
where pymt_dt <= '2008-03-31' ;

commit;



delete from min.tr_inv_detl
from min.tr_inv_detl d,min.tr_inv r
where d.inv_ix = r.inv_ix
and inv_dt <= '2008-03-31' ;


delete from min.tr_inv
where inv_dt <= '2008-03-01' ;
commit ;


delete  FROM "min"."tr_mtf_drnt"
where drnt_dt <= '2008-03-31' ;

delete  FROM "min"."tr_mtf_crnt"
where crnt_dt <= '2008-03-31' ;
commit ;


delete from min.tr_mpurch_detl
from min.tr_mpurch d,min.tr_mpurch r
where d.mpurch_ix = r.mpurch_ix
and doc_dt <= '2008-03-31' ;

delete from min.tr_mpurch_chal
from min.tr_mpurch_chal d,min.tr_mpurch r
where d.mpurch_ix = r.mpurch_ix
and doc_dt <= '2008-03-31' ;

delete from min.tr_mpurch
where doc_dt <= '2008-03-31' ;

commit ;

delete from min.tr_itrn_detl
from min.tr_itrn_detl d,min.tr_itrn r
where d.itrn_ix = r.itrn_ix
and itrn_dt <= '2008-03-31' ;

delete from min.tr_itrn
where itrn_dt <= '2008-03-31' ;

commit ;


delete from min.tr_fa_detl
from min.tr_fa_detl d,min.tr_fa r
where d.fa_ix = r.fa_ix
and fa_date <= '2008-03-31' ;

delete from min.tr_fa
where fa_date <= '2008-03-31' ;

commit ;

delete from min.tr_chal_sale
from min.tr_chal_sale d,min.tr_chal r
where d.chal_ix = r.chal_ix
and chal_dt <= '2008-03-31' ;


delete from min.tr_chal_prod
from min.tr_chal_prod d,min.tr_chal r
where d.chal_ix = r.chal_ix
and chal_dt <= '2008-03-31' ;

//delete from min.tr_chal
//where  chal_dt <= '2008-03-31' ;
//commit ;
//

delete from min.tr_ord_detl
from min.tr_ord_detl d,min.tr_ord r
where d.ord_ix = r.ord_ix
and ord_dt <= '2008-03-01' ;


delete from min.tr_ord
where ord_dt <= '2008-03-01' ;

commit ;







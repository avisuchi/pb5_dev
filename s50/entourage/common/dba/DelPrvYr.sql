// to customize this file chk the foll. 2001-03-31, 00-01


//unsettled bill deleted manually
//banquet,room adv not carryforwarded
//drop and after del create
//create index tr_chrg_I5 on min.tr_chrg(setl_flg, chrg_ix)
//;
// if new prog install min_const to updt with latest db


//select ref_no, chrg_dt
//from min.tr_chrg ch, min.tr_chrg_col cc
//where ch.chrg_ix = cc.chrg_ix
//and ch.chrg_dt <= date( '2013-03-31')
//and setl_flg r4 ++++	= 'N'
//and void_flg = 'N';
//
//select hotel_title from min.df_hotel;
//
//select min(chkin_dtm), min(hguest_id), count(*)
//from min.tr_hguest where chkout_dtm is null;
//

delete  from min.tr_fa_detl
from min.tr_fa_detl fd, min.tr_fa fa
where fd.fa_ix = fa.fa_ix
and fa.fa_date <= date('2021-03-31');

delete  from min.tr_fa 
where fa_date <= date('2021-03-31');


delete from min.tr_chrg_col 
from min.tr_chrg ch, min.tr_chrg_col cc
where ch.chrg_ix = cc.chrg_ix
and ch.chrg_dt <= date( '2021-03-31');

	
delete from min.tr_chrg
where chrg_dt <= date( '2021-03-31');
commit 
;
//and setl_flg = 'Y';
	
//delete from min.tr_chrg
//where chrg_dt <= date( '2021-03-31')
//and void_flg = 'Y';


	
//select count(*) from min.tr_chrg
//where chrg_dt <= date( '2021-03-31');
//
delete from min.tr_bill_detl
from min.tr_bill bl,min.tr_hguest hg, min.tr_bill_detl bd
where bl.bill_date <= date('2021-03-31')
and bl.bill_ix = bd.bill_ix
and bl.hguest_ix = hg.hguest_ix ;
//and (hg.discontinued = 'Y' or hguest_type = 'L');

delete from min.tr_bill
from min.tr_bill bl,min.tr_hguest hg
where bl.bill_date <= date('2021-03-31')
and bl.hguest_ix = hg.hguest_ix
;
//and (hg.discontinued = 'Y' or hguest_type = 'L');
//2228	

commit
;
//select hguest_ix, bill_no, bill_date, bill_net_amt from min.tr_bill bl
//where bl.bill_date <= date('2021-03-31')
//;
// 3, all NC

delete from min.tr_bill_detl
from min.tr_bill bl, min.tr_bill_detl bd
where bl.bill_date <= date('2021-03-31')
and bl.bill_ix = bd.bill_ix
and bl.hguest_ix is null
;

delete from min.tr_bill
from min.tr_bill bl
where bl.bill_date <= date('2021-03-31')
and bl.hguest_ix is null
;

delete from min.tr_void_bill_detl
from min.tr_void_bill bl, min.tr_void_bill_detl bd
where bl.bill_date <= date('2021-03-31')
and bl.bill_ix = bd.bill_ix
;

delete from min.tr_void_bill
from min.tr_void_bill bl
where bl.bill_date <= date('2021-03-31')
;

delete from min.tr_unbilled_kot_detl 
	from min.tr_unbilled_kot kh, min.tr_unbilled_kot_detl kd
	where kh.kot_ix = kd.kot_ix
	and kh.kot_date <= date('2021-03-31')
;
commit
;
delete from min.tr_unbilled_kot
	where kot_date <= date('2021-03-31')
;

delete from min.tr_billed_kot_detl 
	from min.tr_billed_kot kh, min.tr_billed_kot_detl kd
	where kh.kot_ix = kd.kot_ix
	and kh.kot_date <= date('2021-03-31')
;

delete from min.tr_billed_kot
	where kot_date <= date('2021-03-31')
;
/////////
delete from min.ti_itld where itld_dt <= date('2021-03-31')
;

delete from min.tr_issue_detl
from min.tr_issue ih, min.tr_issue_detl id
 where docdt <= date('2021-03-31')
      and ih.issue_ix = id.issue_ix
;

commit
;
delete from min.tr_issue
 where docdt <= date('2021-03-31')
;

delete from min.tr_purch_detl
from min.tr_purch ih, min.tr_purch_detl id
 where docdt <= date('2021-03-31')
      and ih.purch_ix = id.purch_ix
;

delete from min.tr_purch
 where docdt <= date('2021-03-31')
;
delete from min.ti_occu_hguest where occu_dt <= date('2021-03-31')
;
delete from min.ti_occu where occu_dt <= date('2021-03-31')
;
commit
;
//select * from min.ti_pos_bill_no
//;
//select count(*) from min.ti_rmtype_dt where for_dt <= date('2021-03-31')
//;
//select count(*) from min.ti_room_dt where for_dt <= date('2021-03-31')
//;
//// use no-show-marking menu option 
//
//select count(*) from min.tr_lkri
//;
// ???
delete from min.tr_telcalls where chrg_dt < date('2021-03-31')
;

delete from min.tr_hguest_room 
from min.tr_hguest_room hr, min.tr_hguest hg
where hg.hguest_ix = hr.hguest_ix
and hg.chkout_dtm is not null
and hg.discontinued = 'Y'
and date(hg.chkin_dtm) <= date('2021-03-31')
;

delete from min.tr_hguest_cgxf
from min.tr_hguest_cgxf hr, min.tr_hguest hg
where hg.hguest_ix = hr.hguest_ix
and hg.chkout_dtm is not null
and hg.discontinued = 'Y'
and date(hg.chkin_dtm) <= date('2021-03-31')
;

delete from min.tr_hguest_splsrv
from min.tr_hguest_splsrv hr, min.tr_hguest hg
where hg.hguest_ix = hr.hguest_ix
and hg.chkout_dtm is not null
and hg.discontinued = 'Y'
and date(hg.chkin_dtm) <= date('2021-03-31')
;
commit
;
delete
from min.tr_hguest where 
date(chkout_dtm) <= date('2021-03-31')
and discontinued = 'Y'
;


// tabk

delete from min.tr_hguest_tabkopt
from min.tr_hguest_tabkopt ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and ht.for_dt <= date('2021-03-31')
;

delete from min.tr_hguest_tabkdtl
from min.tr_hguest_tabkdtl ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and ht.for_dt <= date('2021-03-31')
;
delete from min.tr_hguest_cgxf
from min.tr_hguest_cgxf ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and ht.for_dt <= date('2021-03-31')
;
delete from min.tr_hguest_tabk 
where for_dt <= date('2021-03-31')
;

commit
;
delete from min.tr_hguest_tabkopt
from min.tr_hguest_tabkopt ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and hg.hguest_id like '%/15-16'
and ht.for_dt is null
;
delete from min.tr_hguest_tabkdtl
from min.tr_hguest_tabkdtl ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and hg.hguest_id like '%/15-16'
and ht.for_dt is null
;
delete from min.tr_hguest_cgxf
from min.tr_hguest_cgxf ho, min.tr_hguest_tabk ht, min.tr_hguest hg
where ho.hguest_ix = ht.hguest_ix
and ho.hguest_ix = hg.hguest_ix
and hg.hguest_id like '%/15-16'
and ht.for_dt is null
;

delete from min.tr_hguest_tabk
from min.tr_hguest_tabk ht, min.tr_hguest hg
where hg.hguest_ix = ht.hguest_ix
and hg.hguest_id like '%/15-16'
and ht.for_dt is null
;


//select hguest_id, hguest_title
//from min.tr_hguest hg
//where not exists (select null from min.tr_chrg ch where ch.hguest_ix = hg.hguest_ix)
//and not exists (select null from min.tr_chrg c2 where c2.orig_hguest_ix = hg.hguest_ix)
//and not exists (select null from min.tr_hguest_tabk ht where ht.hguest_ix = hg.hguest_ix)
//and hg.hguest_id like 'B/%/15-16';
//
delete
from min.tr_hguest_cgxf
from min.tr_hguest hg, min.tr_hguest_cgxf hc
where hg.hguest_ix = hc.hguest_ix
and hg.hguest_id like 'B/%/15-16'
and not exists (select null from min.tr_hguest_tabk ht where ht.hguest_ix = hg.hguest_ix)

// also ( check other tabk tables )


delete from 
min.tr_rmbk_detl where
not exists 
( select null from min.tr_hguest hg where hg.hguest_ix = tr_rmbk_detl.hguest_ix )
and hguest_id like '%15-16'


commit ;


delete
from min.tr_hguest where 
date(chkout_dtm) <= date('2021-03-31')
and discontinued = 'Y'
;
commit ;

//Pay roll


delete from min.ti_py_paysum_co 
from min.ti_py_paysum_co c,min.df_py_prd p
where  c.prd_ix = p.prd_ix
and p.prd_to_dt <= date('2021-03-31') ;



delete from min.ti_py_paysum 
from min.ti_py_paysum c,min.df_py_prd p
where  c.prd_ix = p.prd_ix
and p.prd_to_dt <= date('2021-03-31') ;



delete from min.ti_py_advadj 
from min.ti_py_advadj c,min.df_py_prd p
where  c.prd_ix = p.prd_ix
and p.prd_to_dt <= date('2021-03-31') ;


delete from  min.ti_py_pay 
from min.ti_py_pay  c,min.df_py_prd p
where  c.prd_ix = p.prd_ix
and p.prd_to_dt <= date('2021-03-31') ;



delete from min.tr_py_att 
from min.tr_py_att  c,min.df_py_prd p
where  c.prd_ix = p.prd_ix
and p.prd_to_dt <= date('2021-03-31') ;


delete from  min.tr_py_adv 
where adv_dt <= date('2021-03-31') ;

//delete from min.tr_py_adv 
//where adv_ix not in (select j.adv_ix from min.ti_py_advadj j )
//and adv_dt <= '2021-03-31' ; 

commit ;

delete from min.df_py_leave
where from_dt <= date('2021-03-31') ;

delete from min.df_py_prd
where prd_to_dt <= date('2021-03-31') ;

commit
;


//to chk and run 15-16



delete from min.tr_rmbk_detl
from min.tr_rmbk ih, min.tr_rmbk_detl id
 where to_dt <= date('2021-03-31')
      and ih.rmbk_ix = id.rmbk_ix
;

delete from min.tr_rmbk_pos
from min.tr_rmbk ih, min.tr_rmbk_pos id
 where to_dt <= date('2021-03-31')
      and ih.rmbk_ix = id.rmbk_ix
;
delete from min.tr_rmbk
 where to_dt <= date('2021-03-31')
;

delete  FROM "min"."tr_hguest_tabk"
where for_dt is null;

delete
from min.tr_hguest where 
discontinued = 'Y'
;

DELETE  FROM min.df_rmrt_detl
from min.df_rmrt_detl d,min.df_rmrt r
WHERE r.VALID_TO_DT <= '2021-03-31'
and d.rmrt_ix = r.rmrt_ix;

DELETE  FROM min.df_rmrt_meal
from min.df_rmrt_meal d,min.df_rmrt r
WHERE r.VALID_TO_DT <= '2021-03-31'
and d.rmrt_ix = r.rmrt_ix;

DELETE  FROM min.df_rmrt
WHERE VALID_TO_DT <= '2021-03-31' ;


DELETE  FROM min.df_rmrt_detl
from min.df_rmrt_detl d,min.df_rmrt r,min.df_cust c
WHERE c.rtlist_ix = r.rtlist_ix
and d.rmrt_ix = r.rmrt_ix
and c.discont_yn = 'Y';

DELETE  FROM min.df_rmrt_meal
from min.df_rmrt_meal d,min.df_rmrt r,min.df_cust c
WHERE c.rtlist_ix = r.rtlist_ix
and d.rmrt_ix = r.rmrt_ix
and c.discont_yn = 'Y';

DELETE  FROM min.df_rmrt
from min.df_rmrt r,min.df_cust c
WHERE c.rtlist_ix = r.rtlist_ix
and c.discont_yn = 'Y';

DELETE  FROM min.df_cust
WHERE discont_yn = 'Y';
COMMIT ;

delete from min.tr_wakeup
where date(wakeup_dtm) <= date('2021-03-31')
;
//rmbk,hguest,cust to delete
/////////////////////////////////////warning /////////////////////////////////

delete from min.tr_hguestxxxxx
from min.tr_hguest h
left outer join min.tr_rmbk r on r.hguest_ix = h.hguest_ix
left outer join min.tr_hguest_cgxf x on x.hguest_ix = h.hguest_ix
left outer join min.tr_hguest_room ro on ro.hguest_ix = h.hguest_ix
left outer join min.tr_hguest_splsrv s on s.hguest_ix = h.hguest_ix
left outer join min.tr_hguest_tabk t on t.hguest_ix = h.hguest_ix
left outer join min.tr_hguest_tabkopt o on o.hguest_ix = h.hguest_ix
left outer join min.tr_chrg c on c.hguest_ix = h.hguest_ix
left outer join min.tr_chrg z on z.hguest_ix = h.hguest_ix
where h.discontinued = 'Y'
and r.hguest_ix is null
and x.hguest_ix is null
and ro.hguest_ix is null
and s.hguest_ix is null
and t.hguest_ix is null
and o.hguest_ix is null
and c.hguest_ix is null
and z.hguest_ix is null

;

/////////////////////////////////////warning /////////////////////////////////

delete  from min.df_cust xxxx
from min.df_cust h
left outer join min.df_cust_pos r on r.cust_ix = h.cust_ix
left outer join min.tr_hguest x on x.cust_ix = h.cust_ix
left outer join min.tr_rmbk ro on ro.cust_ix = h.cust_ix
where h.discont_yn  = 'Y'
and r.cust_ix is null
and x.cust_ix is null
and ro.cust_ix is null
;

commit ;
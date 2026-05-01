//select min_mid, count(*)
//	from min.ti_itld
//	where itld_dt < to_date('30-09-2000','dd-mm-yyyy')
//	group by min_mid;

//select count(*) from 
//	min.tr_gnb_spch sh, min.tr_gnb_spchbl_detl sd
//	where sh.spch_ix = sd.spch_ix
//	  and spch_date < to_date('30-09-2000','dd-mm-yyyy')
//	  and sh.chal_prf <> 'P';
//



//select count(*) from min.ti_itld i,
//	min.tr_gnb_spchbl_detl s
//	where i.ref_ix = s.spbl_detl_ix
//	  and i.itld_ix = s.itld_ix
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%'
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
//	  ;
//

//select count(*) from min.ti_itld i,
//	min.tr_gnb_spchbl_detl s
//	where i.ref_ix = s.spbl_detl_ix
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%'
//	  ;


//select i.itld_dt , i.ref_no
//	from min.ti_itld i,
//			min.tr_gnb_spch s
//	where i.ref_ix = s.spch_ix
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
//	order by 1,2
//	;


//select c.ref_no, c.spch_date, s.slno, c.spch_ix, s.spbl_detl_ix 
//	from min.ti_itld i,
//	min.tr_gnb_spchbl_detl s,
//	min.tr_gnb_spch c
//	where i.ref_ix = s.spbl_detl_ix
//	  and i.ref_ix = c.spch_ix
//	  and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%';
//

//select count(*) from 
//	min.ti_itld i,
//	min.tr_gnb_spchbl_detl s
//	where i.ref_ix = s.spbl_detl_ix
//	  and i.itld_ix = s.itld_ix
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%'
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
//	  ;
//

//select count(*) from 
//	min.ti_itld i,
//	min.tr_gnb_spchbl_detl s
//	where i.itld_ix = s.itld_ix
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%'
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
//	  ;

//select count(*) from 
//	min.tr_gnb_spch sh, min.tr_gnb_spchbl_detl sd
//	where sh.spch_ix = sd.spch_ix
//	  and spch_date < to_date('30-09-2000','dd-mm-yyyy')
//	  and sh.chal_prf <> 'P';
//

//----

select s.spbl_detl_ix
//select co.co_cd, h.spch_date, h.ref_no, im.item_cd, im.item_title, s.ch_qnty 
from 
	min.ti_itld i,
	min.tr_gnb_spchbl_detl s,
	min.tr_gnb_spch h,
	min.df_item im,
	min.df_co co
	where i.itld_ix(+) = s.itld_ix
		and s.spch_ix = h.spch_ix
		and s.item_ix = im.item_ix(+)
		and h.co_ix = co.co_ix
		and h.spch_date > to_date('23-11-1998','dd-mm-yyyy')
		and h.chal_prf <> 'P'
		and i.itld_ix is null);
//  order by 1,4,2, 3
//	
	  ;


//select co.co_cd, i.itld_dt, i.ref_no, im.item_cd, im.item_title, i.qnty
//	from min.ti_itld i,
//	min.tr_gnb_spchbl_detl s,
//	min.df_co co,
//	min.df_item im
//	where i.ref_ix = s.spbl_detl_ix(+)
//		and s.spbl_detl_ix is  null
//		and i.item_ix = im.item_ix
//		and i.co_ix = co.co_ix
//		and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
// 	  and i.min_mid like 'd_tr_gnb_spch_detl%'
//	  and not exists ( select null from 
//								min.tr_gnb_spch c 
//							where c.spch_ix = i.ref_ix)
//order by 1,4,2,3
//;
//

//select * from
//	min.tr_gnb_spch s
//	, min.tr_gnb_spchbl_detl d
//	where s.spch_ix = d.spbl_detl_ix;

select i.itld_dt , i.ref_no, s.spch_ix, d.spch_ix, d.spbl_detl_ix
	from min.ti_itld i,
			min.tr_gnb_spch s,
			min.tr_gnb_spchbl_detl d
	where i.ref_ix = s.spch_ix
	  and s.spch_ix <> d.spch_ix
	  and i.itld_ix = d.itld_ix
--  	and i.itld_dt < to_date('30-09-2000','dd-mm-yyyy')
	order by 1,2
	;

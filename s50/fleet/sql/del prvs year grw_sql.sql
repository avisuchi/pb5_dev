//// // SQL For Creating New DB For New Accounting Year // //
//===========================================================

delete from min.tr_fa_item	
from	min.tr_fa_item, min.tr_fa
where 	min.tr_fa.fa_ix = min.tr_fa_item.fa_ix	
and	min.tr_fa.fa_date <= date('2026/03/31') ;

//delete from min.tr_fa_doc	
//from	min.tr_fa_doc, min.tr_fa
//where 	min.tr_fa.fa_ix = min.tr_fa_doc.fa_ix	
//and	min.tr_fa.fa_date <= date('2026/03/31') ;

delete from min.tr_fa_detl	
from	min.tr_fa_detl, min.tr_fa
where 	min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix	
and	min.tr_fa.fa_date <= date('2026/03/31') ;

commit ;
//--------------------
commit ;
delete from min.ti_itld	
where 	min.ti_itld.itld_dt <= date('2026/03/31') ;

delete from min.tr_purch_detl	
from	min.tr_purch, min.tr_purch_detl 	
where 	min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix	
and	min.tr_purch.docdt <= date('2026/03/31') ;

delete from min.tr_purch	
where 	min.tr_purch.docdt <= date('2026/03/31') ;

//		===============================
commit ;
delete from min.tr_issue_detl	
from	min.tr_issue, min.tr_issue_detl 	
where 	min.tr_issue.issue_ix = min.tr_issue_detl.issue_ix	
and	min.tr_issue.docdt <= date('2026/03/31') ;

delete from min.tr_issue	
where 	min.tr_issue.docdt <= date('2026/03/31') ;

//-----------------------

delete from min.tr_sup_bill_detl	
from	min.tr_sup_bill, min.tr_sup_bill_detl 	
where 	min.tr_sup_bill.sup_bill_ix = min.tr_sup_bill_detl.sup_bill_ix	
and	min.tr_sup_bill.docdt <= date('2026/03/31') ;

delete from min.tr_sup_bill	
where 	min.tr_sup_bill.docdt <= date('2026/03/31') ;

delete from min.tr_shortage_detl	
from	min.tr_shortage, min.tr_shortage_detl 	
where 	min.tr_shortage.shortage_ix = min.tr_shortage_detl.shortage_ix	
and	min.tr_shortage.docdt <= date('2026/03/31') ;

delete from min.tr_shortage	
where 	min.tr_shortage.docdt <= date('2026/03/31') ;

delete from min.tr_bill_detl	
from	min.tr_bill, min.tr_bill_detl 	
where 	min.tr_bill.bill_ix = min.tr_bill_detl.bill_ix	
and	min.tr_bill.docdt <= date('2026/03/31') ;

delete from min.tr_bill	
where 	min.tr_bill.docdt <= date('2026/03/31') ;

delete from min.tr_gst_detl
where 	min.tr_gst_detl.trans_dt <= date('2026/03/31') ;

//-----------------------

delete from min.tr_driver	
where 	min.tr_driver.stop_date is not null ;

//-----------------------

delete from min.tr_trip	
where 	min.tr_trip.dep_dt <= date('2026/03/31') ;

//-----------------------

delete from min.tr_tyre_dismount	
where 	min.tr_tyre_dismount.date_dismounted <= date('2026/03/31') ;

//-----------------------

delete from min.tr_sale_detl	
from min.tr_sale, min.tr_sale_detl	
where 	min.tr_sale.sale_ix =  min.tr_sale_detl.sale_ix		
and	min.tr_sale.docdt <= date('2026/03/31') ;

delete from min.tr_sale	
where 	min.tr_sale.docdt <= date('2026/03/31') ;	


//delete from min.tr_pymnt_detl	
//from min.tr_pymnt, min.tr_pymnt_detl	
//where 	min.tr_pymnt.pymnt_ix =  min.tr_pymnt_detl.pymnt_ix		
//and	min.tr_pymnt.docdt <= date('2026/03/31') ;
//
//delete from min.tr_pymnt	
//where 	min.tr_pymnt.docdt <= date('2026/03/31') ;	
//
//
//delete from min.tr_pymnt_detl	
//from min.tr_pymnt, min.tr_pymnt_detl, min.tr_agrmnt, min.tr_agrmnt_detl		
//where 	min.tr_pymnt.pymnt_ix =  min.tr_pymnt_detl.pymnt_ix		
//and	min.tr_pymnt_detl.agrmnt_detl_ix =  min.tr_agrmnt_detl.agrmnt_detl_ix	
//and	min.tr_agrmnt.agrmnt_ix =  min.tr_agrmnt_detl.agrmnt_ix	
//and	min.tr_agrmnt.agrmnt_dt <= date('2026/03/31') ;
//
//delete from min.tr_pymnt	
//where 	not exists	(	select	null
//				from	min.tr_pymnt_detl		
//				where	min.tr_pymnt.pymnt_ix =  min.tr_pymnt_detl.pymnt_ix		
//			)	
//;	
//
//delete from min.tr_fa_detl
//from	min.tr_fa, min.tr_fa_detl	
//where	min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix	
//and	not exists	(	select	null	
//				from	min.tr_pymnt	
//				where	min.tr_fa.fa_ix = min.tr_pymnt.fa_ix	
//			)	
//and	min.tr_fa.min_mid = 'd_tr_pymnt_1'	
//;
//
//delete from min.tr_fa
//from	min.tr_fa
//where	not exists	(	select	null	
//				from	min.tr_pymnt	
//				where	min.tr_fa.fa_ix = min.tr_pymnt.fa_ix	
//			)	
//and	min.tr_fa.min_mid = 'd_tr_pymnt_1'	
//;
//
//delete from min.tr_pymnt	
//where 	not exists	(	select	null
//				from	min.tr_pymnt_detl		
//				where	min.tr_pymnt.pymnt_ix =  min.tr_pymnt_detl.pymnt_ix		
//			)	
//;	
//
//
//delete from min.tr_agrmnt_detl	
//from min.tr_agrmnt, min.tr_agrmnt_detl	
//where 	min.tr_agrmnt.agrmnt_ix =  min.tr_agrmnt_detl.agrmnt_ix		
//and	min.tr_agrmnt.agrmnt_dt <= date('2026/03/31') ;
//
//delete from min.tr_agrmnt	
//where 	min.tr_agrmnt.agrmnt_dt <= date('2026/03/31') ;

//-----------------------

delete from min.ti_py_paysum_co	
;

delete from min.ti_py_paysum
;
delete from min.ti_py_advadj	
;
delete from min.ti_py_pay	
;

delete from min.tr_py_adv	
where	min.tr_py_adv.adv_dt <= date('2026/03/31')	
;

delete from min.tr_py_att	
;

//------------------------
delete from min.tr_fa	
where 	min.tr_fa.fa_date <= date('2026/03/31') ;

//
commit ;


truncate table min.tmp_item_issue ; 
truncate table min.tmp_cash_flow ; 
truncate table min.tmp_driver_sal ; 
truncate table min.tmp_month_pos ; 
truncate table min.tmp_net_veh_rep ; 
truncate table min.tmp_trial ; 
truncate table min.tmp_veh_rep ; 
truncate table min.tmp_veh_rep_tyre ; 
truncate table min.tmp_vehicle_bill ; 
truncate table min.tmp_vehirun ; 

//select * from min.tr_fa f
//left outer join min.tr_bill b on f.fa_ix = b.fa_ix 
//and f.fa_date <= date('2026/03/31') 
//and b.fa_ix is not null;
//
//
//select * from min.tr_fa f
//where fa_ix in (select b.fa_ix  from min.tr_trip b )
//and f.fa_date <= date('2026/03/31') ;
//

//select trip_ix from min.tr_trip t
//where t.trip_ix  in (select b.trip_ix  from min.tr_bill_detl b, min.tr_bill d 
//where b.bill_ix = d.bill_ix )
//and  	t.dep_dt <= date('2026/03/31')  ;

//select * from min.tr_fa t
//where t.fa_ix  in (select b.fa_ix  from  min.tr_trip b )
//and  	fa_date <= date('2026/03/31')  ;


//delete from min.tr_trip	
//where 	min.tr_trip.dep_dt <= date('2026/03/31') 
//and trip_ix not in(
//select trip_ix from min.tr_trip t
//where t.trip_ix  in (select b.trip_ix  from min.tr_bill_detl b, min.tr_bill d 
//where b.bill_ix = d.bill_ix )
//and  	t.dep_dt <= date('2026/03/31'))  ;
//commit ;


delete from min.tr_fa	
where 	min.tr_fa.fa_date <= date('2026/03/31') 
and fa_ix not in (select t.fa_ix from min.tr_fa t
where t.fa_ix  in (select b.fa_ix  from  min.tr_trip b )
and  	fa_date <= date('2026/03/31')) ;
commit ;
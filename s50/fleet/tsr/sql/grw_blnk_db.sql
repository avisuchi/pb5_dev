truncate table "min"."tr_tyre_dismount" ;
truncate table  "min"."tr_trip" ;
truncate table min.tr_cons ;
truncate table min.tr_sale_detl ;
truncate table min.tr_sale;
truncate table "min"."tr_sup_bill_detl" ;
truncate table "min"."tr_sup_bill" ;
truncate table "min"."tr_shortage_detl";
truncate table "min"."tr_shortage" ;
truncate table "min"."tr_pymnt_detl";
truncate table "min"."tr_pymnt";
truncate table"min"."tr_purch_detl";
truncate table"min"."tr_purch";
truncate table "min"."tr_prev_repair";
truncate table "min"."tr_issue_detl";
truncate table "min"."tr_issue";
truncate table"min"."tr_driver";
truncate table"min"."tr_bill_detl";
truncate table"min"."tr_bill";
truncate table"min"."tr_fa_item";
truncate table"min"."tr_fa_doc";
truncate table"min"."tr_fa_detl";
truncate table"min"."tr_fa";
truncate table"min"."tr_agrmnt_detl";
truncate table"min"."tr_agrmnt";
truncate table "min"."ti_itld" ;
truncate table min.tr_gst_detl ;
delete from min.ti_py_paysum_co	
;

delete from min.ti_py_paysum
;
delete from min.ti_py_advadj	
;
delete from min.ti_py_pay	
;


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
update min.tr_gnb_sppu_spr
set notes = null
;
commit
;

alter table min.tr_gnb_sppu_spr modify notes numeric(10,2) ;

update min.tr_gnb_sppu_spr
set notes = 0
;
commit
;

//fa post id
d_tr_gnb_sppu_spr_1	TAX_AMT
VEHICLE_PURCHASE_AL	wb_stax_amt

//window to add 
w_rjob_work_list,
w_rjob_list
w_stk_stmt_detl_FS
w_veh_stk_reg_chas_wise
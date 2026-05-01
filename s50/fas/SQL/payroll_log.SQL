delete from "min"."tr_py_recv"
;
delete from "min"."tr_py_pmnt"
;
delete from "min"."tr_py_att"
;
delete from "min"."tr_py_adv"
;
delete from "min"."ti_py_paysum_co"
;
delete from "min"."ti_py_paysum"
;
delete from "min"."ti_py_pay"
;
delete from "min"."ti_py_advadj"
;



delete from min.tr_fa
where min_mid = 'd_py_pay_1'
;
delete from min.tr_fa_detl
where fa_ix in ( select fa_ix from min.tr_fa
where min_mid = 'd_ti_py_pay_1')
;
delete from min.tr_fa_detl
where fa_ix in ( select fa_ix from min.tr_fa
where min_mid = 'd_py_fa_1')
;
delete from min.tr_fa
where min_mid = 'd_py_fa_1'
;
delete from min.tr_fa
where min_mid = 'd_ti_py_pay_1'
;

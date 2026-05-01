//-- Processing Period
drop public synonym df_py_prd
;
create public synonym df_py_prd for df_kael_py_prd
;
grant all on df_py_prd to min_user
;
//--
//--  codept, rates ; constants applicable to all employees and co are
//  kept here, empe = employee, empr = employer 
//
drop public synonym df_py_codept
;
create public synonym df_py_codept for df_kael_py_codept
;
grant all on df_py_codept to min_user
;
//
//  Employee static information & rates
//  create two entry programs, one usual, one tabular for rates update
drop public synonym df_py_emp
;
create public synonym df_py_emp for df_kael_py_emp
;
grant all on df_py_emp to min_user
;
// attendance
drop public synonym tr_py_att
;
create public synonym tr_py_att for tr_kael_py_att
;
grant all on tr_py_att to min_user
;
//
// employee Pay per period as calculaled ; generated 
//
//
drop public synonym ti_py_pay
;
create public synonym ti_py_pay for ti_kael_py_pay
;
grant all on ti_py_pay to min_user
;
//
//  sum of pay components for each period and
//  calculations based on the sum
//
drop public synonym ti_py_paysum
;
create public synonym ti_py_paysum for ti_kael_py_paysum
;
grant all on ti_py_paysum to min_user
;
//
//  sum of pay components for each period co. wise and
//  calculations based on the sum dept
//
drop public synonym ti_py_paysum_co
;
create public synonym ti_py_paysum_co for ti_kael_py_paysum_co
;
grant all on ti_py_paysum_co to min_user
;

drop public synonym tr_py_adv
;
create public synonym tr_py_adv for tr_kael_py_adv
;
grant all on tr_py_adv to min_user
;

drop public synonym ti_py_advadj
;
create public synonym ti_py_advadj for ti_kael_py_advadj
;
grant all on ti_py_advadj to min_user
;
//
// leave
//
//
drop public synonym df_py_leave
;
create public synonym df_py_leave for df_kael_py_leave
;
grant all on df_py_leave to min_user
;

//


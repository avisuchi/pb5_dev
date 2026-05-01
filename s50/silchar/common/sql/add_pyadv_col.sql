//alter table min.tr_py_adv add(deduct_from date,
//                              suspend_deduct varchar(10));
update min.tr_py_adv
set suspend_deduct = 'D'
where suspend_deduct is null ;

update min.tr_py_adv
set deduct_from = adv_dt
where deduct_from is null ;

commit ;
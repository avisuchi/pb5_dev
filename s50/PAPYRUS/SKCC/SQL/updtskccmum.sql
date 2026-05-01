delete from min.tr_fa_detl
where fa_ix in (select fa_ix from min.tr_fa 
                where min_mid = 'd_tr_purch_1'
                  and fa_ix not in (select fa_ix from min.tr_purch));    


delete from min.tr_fa
where fa_ix not in (select fa_ix from min.tr_purch)
and  min_mid = 'd_tr_purch_1' ;


commit ;
        
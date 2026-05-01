select max(c.co_cd),max(fa.ref_no),max(fa.fa_date),sum(amt),max(fa.min_mid) ,max(fa.fa_ix)
from min.tr_fa_detl fd, min.tr_fa fa,min.df_co c
where fd.fa_ix = fa.fa_ix
and fa.co_ix = c.co_ix
group by fd.fa_ix
having sum(amt) <> 0  ;

//update min.dF_ac
//set ac_cd = '**' + ac_cd 
//where ac_ix in (select  max(ac_ix)
//from min.dF_ac
//group by ac_cd
//having count(*) > 1 )
//;
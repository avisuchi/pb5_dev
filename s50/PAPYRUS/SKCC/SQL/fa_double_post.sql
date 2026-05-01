//select f.fa_ix,f.min_mid,fa_date,ref_no,ac_title,drcr,amt,d.narration from min.tr_fa f,min.tr_fa_detl d,min.df_ac a
//where f.fa_ix = d.fa_ix
//and fa_date = '2015-03-09'
//and d.ac_ix = a.ac_ix
//and ref_no = '0409'
//order by 1
//;

select f.fa_ix,f.min_mid,fa_date,ref_no,ac_title,drcr,amt,d.narration 
from min.tr_fa_detl d,min.df_ac a,min.tr_fa f
left outer join min.tr_chal_inv i on i.fa_ix = f.fa_ix 
where f.fa_ix = d.fa_ix
and d.ac_ix = a.ac_ix
and f.min_mid = 'd_tr_chal_inv_1'
and i.fa_ix is null


;


select * from min.tr_fa f left outer join min.tr_chal_inv v on f.fa_ix = v.fa_ix 
where f.min_mid = 'd_tr_chal_inv_1'
and v.fa_ix is null;


select * from min.tr_fa_detl
where fa_ix in (1105051038,1105059654);

select * from min.tr_fa
where fa_ix in (1105051038,1105059654);

delete from min.tr_fa_detl
where fa_ix in (1105051038,1105059654);

delete * from min.tr_fa
where fa_ix in (1105051038,1105059654);




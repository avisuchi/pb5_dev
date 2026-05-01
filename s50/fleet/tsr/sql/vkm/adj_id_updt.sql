//select * from min.tr_fa f ,min.tr_fa_detl fd
//where min_mid like 'd_tr_sale_5%' 
//and f.fa_ix = fd.fa_ix
//and fd.slno in (1,2) 
//order by f.fa_ix,fd.slno;
//


update min.tr_fa_detl
set adj_id = (select fd.adj_id from min.tr_fa_detl fd where fd.slno = 1 and fd.fa_ix = min.tr_fa_detl.fa_ix)
where  slno = 2
and adj_id is null
and min.tr_fa_detl.fa_ix in(select distinct f.fa_ix from min.tr_fa f where min_mid like 'd_tr_sale_5%' )  ;


commit ;



update min.tr_fa_detl
set adj_id = null
where  slno = 1
and min.tr_fa_detl.fa_ix in(select distinct f.fa_ix from min.tr_fa f where min_mid like 'd_tr_sale_5%' )  ;

commit ;





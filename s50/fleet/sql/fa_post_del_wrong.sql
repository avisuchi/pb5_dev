delete from min.tr_fa_detl
where fa_ix in (
select fa_ix from min.tr_fa
where fa_ix not in (select c.fa_ix from min.tr_cons c)
and min_mid = 'd_tr_cons_1' );

delete from min.tr_fa
where fa_ix in (
select fa_ix from min.tr_fa
where fa_ix not in (select c.fa_ix from min.tr_cons c)
and min_mid = 'd_tr_cons_1' );

commit ;
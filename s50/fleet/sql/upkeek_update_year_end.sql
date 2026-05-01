update  min.tr_fa_detl d
set d.amt = 0
where  d.fa_ix in(
select distinct d.fa_ix from min.tr_fa_detl d, min.tr_fa f
where d.fa_ix = f.fa_ix
and d.ac_ix = 504000000039 
and fa_date < '2015-04-01');

commit ;

update  min.tr_fa d
set d.fa_date = '2015-04-01'
where  d.fa_ix in(
select distinct d.fa_ix from min.tr_fa_detl d, min.tr_fa f
where d.fa_ix = f.fa_ix
and d.ac_ix = 504000000039 
and fa_date < '2015-04-01');

commit ;
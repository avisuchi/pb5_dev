select
fd.adj_id,
(select list(isnull(fa0.ref_no,'')) 
  from min.tr_fa_detl fd0, min.tr_fa fa0
 where fa0.fa_ix = fd0.fa_ix
   and fd0.adj_id = fd.adj_id) as ref_no,
fa.fa_date,
fa.ref_no as ref_no_2,
(select list(isnull(f1.cq_no,'')) from min.tr_fa_detl f1 where f1.fa_ix = fa.fa_ix) as cq_nos,
fd.amt,
(select sum(fd2.amt) 
  from min.tr_fa_detl fd2
 where fd2.adj_id = fd.adj_id) as bal_amt,
isnull(fa.narration,'') +',' + isnull(fd.narration,''),
' '

from 
min.tr_fa_detl fd, 
min.tr_fa fa,
min.df_ac ac 
where fd.ac_ix = ac.ac_ix
and fd.fa_ix = fa.fa_ix
and ac.ac_title like 'CMC%'
order by 2, 3;

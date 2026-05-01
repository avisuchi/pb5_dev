select
fd.adj_id,
list(fa.ref_no),
min(fa.fa_date),
sum(fd.amt)
from 
min.tr_fa_detl fd, 
min.tr_fa fa,
min.df_ac ac 
where fd.ac_ix = ac.ac_ix
and fd.fa_ix = fa.fa_ix
and ac.ac_title like 'CMC%'
group by fd.adj_id
order by 2, 3;

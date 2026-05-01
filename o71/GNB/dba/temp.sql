//select la.fa_ix , la.log_id,la.new_log_id, ld.slno ,ld.ac_ix
//from min.log_fa la, min.log_fa_detl ld 
//where la.log_id = ld.log_id 
////and la.log_id <> 0 
////and la.fa_ix = 2000023767
//and la.fa_ix = ld.fa_ix
//order by la.fa_ix, la.log_id, ld.slno;

//2005878346


//select * from min.tr_fa f, min.tr_fa_detl d
//where f.fa_ix = d.fa_ix 
//and f.fa_ix = 2000023767;

select * from min.log_fa  f 
//where f.fa_ix = d.fa_ix  
where f.change_type = 'U'
and f.new_log_id is null
order by f.fa_ix,
f.log_id ;


select *
from min.log_fa_detl ld
	, min.log_fa la
where la.fa_ix = 2000023767
and la.new_log_id = ld.log_id
and ld.fa_ix = la.fa_ix
order by la.new_log_id, slno ;

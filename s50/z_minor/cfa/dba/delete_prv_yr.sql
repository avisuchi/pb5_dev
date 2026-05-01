//select max(fa_date) from min.tr_fa ;

truncate table min.tr_inv_detl;
truncate table min.tr_inv;
truncate table min.tr_fa_detl;
truncate table min.tr_fa;
truncate table min.tr_fa_detl_log;
truncate table min.tr_fa_log;
delete from min.tr_job where job_dt < '2026-01-01' ; 
commit ;
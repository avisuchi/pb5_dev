

update min.tr_cons
set docno = right('000000'||number(*),6)
where  unloading_dt >= '2020-04-01'
order by unloading_dt,docno asc ;


commit ;


select right('000000'||number(*),6),docno from min.tr_cons
where  unloading_dt >= '2020-04-01'
order by unloading_dt,docno asc ;

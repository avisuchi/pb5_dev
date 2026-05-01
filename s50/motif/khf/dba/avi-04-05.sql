alter table min.tr_mpurch_detl add(chal_ix bigint);
alter table min.tr_mpurch_detl add (
	foreign key (chal_ix) references min.tr_chal(chal_ix));

select * from min.tr_mpurch_chal
where slno > 1 ;

update min.tr_mpurch_detl d,min.tr_mpurch_chal c
 set d.chal_ix = c.chal_ix
where d.mpurch_ix = c.mpurch_ix ;

commit ;
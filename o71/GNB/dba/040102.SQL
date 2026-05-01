alter table df_gnb_mjrclm
add (job_type varchar2(15), spares_amt number(12,2));

create table tr_gnb_rjob_aggr_spec
( 	rjob_ix				number(18,0) 			not null 
														constraint tr_gnb_rjob_aggr_spec_F1 
														references df_gnb_rjob( rjob_ix ),  
  	rjob_aggr_spec_ix	number(18,0) 			constraint tr_gnb_rjob_aggr_spec_PK primary key,
  	aggr_spec										varchar2(2000), 

	
	unit_slno										varchar2(50)
)
;

create index tr_gnb_rjob_aggr_spec_I1 on tr_gnb_rjob_aggr_spec( rjob_ix );


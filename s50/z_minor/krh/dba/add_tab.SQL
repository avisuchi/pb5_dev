//// New Tables To Be Created
//// ========================


////	14th january 2003

drop table	min.tr_req_detl	;

create table	min.tr_req_detl	
(	
	req_detl_ix		numeric(18,0)	not null									,
	req_ix			numeric(18,0)	not null									,
	slno				numeric(5,0)												,
	docno				varchar(20)													,
	docdt				date															,
	gross_amt		numeric(12,2)												,
	add_rate			numeric(12,2)												,
	add_amt			numeric(12,2)												,
	ded_rate			numeric(12,2)												,
	ded_amt			numeric(12,2)												,
	net_amt			numeric(12,2)												,
	add_narr			varchar(500)												,
	ded_narr			varchar(500)												,
	narr				varchar(500)												,
	primary key	(req_detl_ix)													,	
	foreign key req_master_fk (req_ix)	references min.tr_req (req_ix)			
);
 
grant all on	min.tr_req_detl	to	 min_user	;


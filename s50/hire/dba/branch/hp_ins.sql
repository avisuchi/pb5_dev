//	//	hp_ins.sql To Be Executed At All Branches	//	//

//	//	Latest Updation On : 19th Sep 2002



//	Amortisation Schedule Details

drop table	min.tr_amor_sch ;

create table min.tr_amor_sch 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	amor_sch_ix			numeric(18,0)	not null								, 
	co_ix 				numeric(18,0)	not null								, 
	docno 				varchar(20)												,
	docdt 				date														,
	cust_detl 			varchar(500)											,
	fin_amt				numeric(12,2)											,	
	instl_amt			numeric(12,2)											,	
	instl_dt 			date														,
	no_of_instl			numeric(5,0)											,	
	interval_mnth		numeric(5,0)											,	
	irr_perc				numeric(12,6)											,	
	notes     			varchar(500)											,
	primary key (amor_sch_ix)													,	
	foreign key pdch_co_ix (co_ix)	references min.df_co (co_ix)	
);	

grant all on min.tr_amor_sch to min_user		;	


drop table	min.tr_amor_sch_detl	;

create table	min.tr_amor_sch_detl					
(	
	amor_sch_detl_ix	numeric(18,0)	not null								,	
	amor_sch_ix			numeric(18,0)	not null								,	
	slno					numeric(5,0)											,	
	instl_no				numeric(5,0)											,	
	due_dt				date														,	
	no_of_days			numeric(5,0)											,	
	op_prnc 				numeric(12,2)											,           
	amt	 				numeric(12,2)											,           
	prnc_amt				numeric(12,2)											,           
	intt_amt				numeric(12,2)											,           
	clo_prnc 			numeric(12,2)											,           
	notes     			varchar(500)											,	
	inex_ty				varchar(1)												,
	primary key (amor_sch_detl_ix)											,		
	foreign key asch_master_fk (amor_sch_ix)	references min.tr_amor_sch (amor_sch_ix)	
);

grant all on min.tr_amor_sch_detl to min_user		;	



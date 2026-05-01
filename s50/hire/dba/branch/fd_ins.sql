//	//	fd_ins.sql To Be Executed At All Branches	//	//

//	//	Latest Updation On : 19th Sep 2002



drop table	min.tr_pmwd_detl			;

create table min.tr_pmwd_detl				
(	
	pmwd_detl_ix			numeric(18,0)									,		
	pmwd_ix					numeric(18,0)									,		
	slno						numeric(5,0)									,		
	st_int_dt				date												,
	en_int_dt				date												,
	nos_day_month			numeric(5,0)									,		
	st_prn_amt				numeric(12,2)									,
	int_amt					numeric(12,2)									,
	tds_amt					numeric(12,2)									,
	en_prn_amt				numeric(12,2)									,
	notes						varchar(500)									,
	primary key	(pmwd_detl_ix)												,
	foreign key pmwd_master_fk (pmwd_ix)	references min.tr_pmwd (pmwd_ix)	
);

grant all on min.tr_pmwd_detl to min_user	;		


//Repayment/Renewal Details

drop table	min.tr_repren			;

create table min.tr_repren				
(	
	min_uid				varchar(50)		not null default current user	,
	min_mid        	varchar(50)												,
	min_stat       	varchar(50)												,
	repren_ix			numeric(18,0)	not null								,		
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	doc_type				varchar(3)												,	
	pb_ix					numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	notes					varchar(500)											,	
	primary key	(repren_ix)														,
	foreign key repren_co_fk (co_ix)	references min.df_co (co_ix)	,	
	foreign key repren_pb_fk (pb_ix)	references min.df_pb (pb_ix)	
);

grant all on min.tr_repren to min_user	;		


drop table	min.tr_repren_detl			;

create table min.tr_repren_detl				
(	
	repren_detl_ix			numeric(18,0)									,		
	repren_ix				numeric(18,0)									,		
	slno						numeric(5,0)									,		
	rep_ren					varchar(1)										,
	fd_ix						numeric(18,0)									,
	old_fd_ix				numeric(18,0)									,
	new_fd_ix				numeric(18,0)									,
	ac_ix						numeric(18,0)									,
	amt						numeric(12,2)									,
	drcr						varchar(1)										,
	cq_no						varchar(20)										,
	narration				varchar(2000)									,
	adj_id					numeric(18,0)									,
	primary key	(repren_detl_ix)											,
	foreign key repren_master_fk (repren_ix)	references min.tr_repren (repren_ix)	,	
	foreign key repren_fd_fk (fd_ix)	references min.df_fd (fd_ix)	,	
	foreign key repren_ac_fk (ac_ix)	references min.df_ac (ac_ix)		
);

grant all on min.tr_repren_detl to min_user	;		


//TDS On Brokerage

drop table	min.tr_brktds			;

create table min.tr_brktds				
(	
	min_uid				varchar(50)		not null default current user	,
	min_mid        	varchar(50)												,
	min_stat       	varchar(50)												,
	brktds_ix			numeric(18,0)	not null								,
	fd_brok_ix			numeric(18,0)											,
	fd_ix					numeric(18,0)											,
	brok_amt				numeric(12,2)											,	
	tds_rt				numeric(12,2)											,
	tds_amt				numeric(12,2)											,
	post_fd_ix			numeric(18,0)											,
	brok_dt				date														,	
	notes					varchar(500)											,	
	primary key	(brktds_ix)														,
	foreign key brktds_fd_fk (fd_ix)	references min.df_fd (fd_ix)	
);

grant all on min.tr_brktds to min_user	;		


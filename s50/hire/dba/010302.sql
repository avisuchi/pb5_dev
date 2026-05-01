//	//	02nd Mar 2001


//Create A/c List

drop table	min.df_aclist	;

create table	min.df_aclist	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	aclist_ix			numeric(18,0)	not null								,
 	co_ix					numeric(18,0)											,
	aclist_name			varchar(50)		not null								,
	notes					varchar(500)											,	
	primary key	( aclist_ix )													
);	

grant all on min.df_aclist to min_user		;	


drop table	min.df_aclist_detl	;

create table min.df_aclist_detl				
(	
	aclist_detl_ix		numeric(18,0)	not null								,		
	aclist_ix			numeric(18,0)	not null								,		
	slno					numeric(5,0)											,		
	ac_ix					numeric(18,0)	not null								,	
 	co_ix					numeric(18,0)											,
	aclist_name			varchar(50)		not null								,
	primary key	( aclist_detl_ix )											,	
	foreign key aclist_master_fk (aclist_ix)	references min.df_aclist (aclist_ix)			
);

grant all on min.df_aclist_detl to min_user		;	
 
create unique index 	aclist_ac		
	on	min.df_aclist_detl	( aclist_name, ac_ix )	;



//Scheme Detail

drop table	min.df_sche_detl			;

create table min.df_sche_detl				
(	
	sche_detl_ix			numeric(18,0)									,		
	sche_ix					numeric(18,0)									,		
	slno						numeric(5,0)									,		
	premat_int_rt			numeric(12,2)									,
	premat_mat_amt			numeric(12,2)									,
	premat_upto_days		numeric(5,0)									,
	premat_upto_months	numeric(5,0)									,
	primary key	(sche_detl_ix)												,
	foreign key sc_master_fk (sche_ix)	references min.df_sche (sche_ix)			
);

grant all on min.df_sche_detl to min_user			;		



//Fixed Deposit Detail		

drop table	min.df_fd_detl			;

create table min.df_fd_detl				
(	
	fd_detl_ix				numeric(18,0)									,		
	fd_ix						numeric(18,0)									,		
	slno						numeric(5,0)									,		
	depo_ac_ix				numeric(18,0)									,
	depo_ac_amt				numeric(12,2)									,
	depo_ac_drcr			varchar(1)										,
	narration				varchar(200)									,
	primary key	(fd_detl_ix)												,
	foreign key fd_master_fk (fd_ix)	references min.df_fd (fd_ix)	,				
	foreign key fd_depo_ac_fk (depo_ac_ix)	references min.df_ac (ac_ix)		
);

grant all on min.df_fd_detl to min_user	;		



//Premature Withdrawals Details

drop table	min.tr_pmwd			;

create table min.tr_pmwd				
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	pmwd_ix				numeric(18,0)	not null								,		
	pmwd_dt				date														,
	docno					varchar(20)												,
	docdt					date														,
	co_ix					numeric(18,0)											,
	fd_ix					numeric(18,0)											,		
	sche_ix				numeric(18,0)											,
	fd_period			numeric(5,0)											, 
	int_pbl				varchar(1)												,
	days_months			varchar(1)												,
	fd_fr_date			date														,		
	fd_to_date			date														,		
	no_of_days			numeric(5,0)											, 
	no_of_months		numeric(5,0)											, 
	fd_tot_int			numeric(12,2)											,
	fd_tot_tds			numeric(12,2)											,
	fd_amt				numeric(12,2)											,
	int_rate				numeric(12,2)											,
	int_amt				numeric(12,2)											,
	gr_int_amt			numeric(12,2)											,
	tds_rate				numeric(12,2)											,
	tds_amt				numeric(12,2)											,
	net_tds_amt			numeric(12,2)											,
	net_int_amt			numeric(12,2)											,
	net_paybl_amt		numeric(12,2)											,
	chq_no				varchar(20)												,
	chq_dt				date														,
	chq_bank				varchar(100)											,
	pb_ix					numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	fd_ac_ix				numeric(18,0)											,
	fd_ac_drcr			varchar(1)												,
	int_amt_fa			numeric(12,2)											,
	int_ac_ix			numeric(18,0)											,
	int_ac_drcr			varchar(1)												,
	tds_amt_fa			numeric(12,2)											,
	tds_ac_ix			numeric(18,0)											,
	tds_ac_drcr			varchar(1)												,
	paid_amt_fa			numeric(12,2)											,
	paid_ac_ix			numeric(18,0)											,
	paid_ac_drcr		varchar(1)												,
	narration			varchar(2000)											,			
	notes					varchar(500)											,	
	primary key	(pmwd_ix)														,
	foreign key pmwd_co_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key pmwd_fd_ix (fd_ix)	references min.df_fd (fd_ix)	,			
	foreign key pmwd_sche_ix (sche_ix)	references min.df_sche (sche_ix)		
);

grant all on min.tr_pmwd to min_user	;		


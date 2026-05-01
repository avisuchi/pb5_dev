// //  Transaction Tables For New Fixed Deposit System  // //

//	//	Latest Updation On : 20th Sep 2002


//Payable ( Interest Warrant Generation Scheme - I )

drop table	min.tr_pabl			;

create table min.tr_pabl					
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	pabl_ix				numeric(18,0)											,		
	pabl_date			date														,
	co_ix					numeric(18,0)											,
	sche_ix				numeric(18,0)											,
	fd_ix					numeric(18,0)											,		
	pabl_fr_date		date														,
	pabl_to_date		date														,
	fd_amt				numeric(15,2)											,
	fd_cust_ix_1		numeric(18,0)											,
	fd_cust_ix_2		numeric(18,0)											,
	fd_cust_ix_3		numeric(18,0)											,
	int_st_date			date														,
	int_en_date			date														,
	int_days				numeric(5,0)											,
	int_pbl				varchar(1)												,
	int_rate				numeric(12,2)											,
	int_amt				numeric(12,2)											,
	dep_tds_rate		numeric(12,2)											,
	int_tds				numeric(12,2)											,
	dep_wrr_no			varchar(10)												,
	dep_wrr_type		varchar(1)												,
	iss_int_wrr			varchar(1)												,
	dep_narration		varchar(200)											,		
	dep_bank_name		varchar(100)											,		
	dep_wrr_date		date														,		
	fd_brok_ix			numeric(18,0)											,
	brk_st_date			date														,
	brk_en_date			date														,
	brk_days				numeric(5,0)											,
	brk_pbl				varchar(1)												,
	brk_rt_1				numeric(12,2)											,
	brk_amt_1			numeric(12,2)											,
	brk_rt_2				numeric(12,2)											,
	brk_amt_2			numeric(12,2)											,
	brk_rt_3				numeric(12,2)											,
	brk_amt_3			numeric(12,2)											,
	brk_tds_rt			numeric(12,2)											,
	brk_tds				numeric(12,2)											,
	brk_wrr_no			varchar(10)												,
	brk_wrr_type		varchar(1)												,
	iss_brk_wrr			varchar(1)												,
	brk_wrr_date		date														,
	notes					varchar(500)											,
	fa_ix					numeric(18,0)											,		
	tds_on_int_basis	varchar(3)												,	
	form_15h_recvd		varchar(1)												,	
	form_15h_rcpt_dt	date														,
	primary key	( pabl_ix )														,
	foreign key pabl_co_fk (co_ix)	references min.df_co (co_ix)	,	
	foreign key pabl_sche_ix (sche_ix)	references min.df_sche (sche_ix)		,
	foreign key pabl_fd_ix (fd_ix)	references min.df_fd (fd_ix)				,		
	foreign key pabl_cu1_ix (fd_cust_ix_1)	references min.df_cust_fd (cust_ix)	,
	foreign key pabl_cu2_ix (fd_cust_ix_2)	references min.df_cust_fd (cust_ix)	,
	foreign key pabl_cu3_ix (fd_cust_ix_3)	references min.df_cust_fd (cust_ix)		
);	

grant all on min.tr_pabl to min_user			;	


//-----------------------------------------------------------
//
//Deis	( Interest Provision Generation Scheme - II )

drop table		min.tr_deis			;

create table min.tr_deis					
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	deis_ix				numeric(18,0)											,		
	co_ix					numeric(18,0)											,
	sche_ix				numeric(18,0)											,
	fd_ix					numeric(18,0)											,		
	cust_ix				numeric(18,0)											,
	deis_fr_date		date														,
	deis_to_date		date														,
	deis_st_date		date														,
	deis_en_date		date														,
	deis_days			numeric(5,0)											,
	fd_due_date			date														,
	fd_amt				numeric(12,2)											,
	st_prn_amt			numeric(12,2)											,
	en_prn_amt			numeric(12,2)											,
	sche_rt				numeric(12,2)											,
	qrs_int				numeric(12,2)											,
	tds_rt				numeric(12,2)											,
	tds_int				numeric(12,2)											,
	fd_brok_ix			numeric(18,0)											,
	rep_date				date														,
	brk_rt_1				numeric(12,2)											,
	brk_amt_1			numeric(12,2)											,
	brk_rt_2				numeric(12,2)											,
	brk_amt_2			numeric(12,2)											,
	brk_rt_3				numeric(12,2)											,
	brk_amt_3			numeric(12,2)											,
	brk_tds_rt			numeric(12,2)											,
	brk_tds_amt			numeric(12,2)											,
	brk_wrr_no			varchar(6)												,
	brk_wrr_type		varchar(1)												,
	iss_brk_wrr			varchar(1)												,
	pmt_date				date														,
	notes					varchar(500)											,
	fa_ix					numeric(18,0)											,										
	tds_on_int_basis	varchar(3)												,	
	form_15h_recvd		varchar(1)												,	
	form_15h_rcpt_dt	date														,
	primary key	( deis_ix )														,
	foreign key deis_co_fk (co_ix)	references min.df_co (co_ix)	,	
	foreign key deis_sche_ix (sche_ix)	references min.df_sche (sche_ix)			,
	foreign key deis_fd_ix (fd_ix)	references min.df_fd (fd_ix)					,		
	foreign key deis_cust_fd_ix (cust_ix)	references min.df_cust_fd (cust_ix)		
);

grant all on min.tr_deis to min_user			;	


//-----------------------------------------------------------
//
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


//-----------------------------------------------------------
//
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


//-----------------------------------------------------------
//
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


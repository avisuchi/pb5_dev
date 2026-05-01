// //  Master Tables For New Fixed Deposit System  // //

//	//	Latest Updation On : 20th Sep 2002


//T.D.S. Information

drop table	min.df_tdsrt		;

create table min.df_tdsrt			
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	tdsrt_ix				numeric(18,0)	not null								,
	tdsrt_date			date														,	
	tdsrt_type			varchar(1)												,	
	tdsrt_int_rate		numeric(12,2)											,	
	tdsrt_brk_rate		numeric(12,2)											,
	co_ix					numeric(18,0)											,
	notes					varchar(500)											,
	exempt_upto_amt_int	numeric(12,2)										,	
	exempt_upto_amt_brk	numeric(12,2)										,	
	primary key	(tdsrt_ix)														,	
	foreign key tdsrt_co_fk (co_ix)	references min.df_co (co_ix)			
);	

grant all on min.df_tdsrt to min_user		;	


//Scheme Information

drop table	min.df_sche			;

create table min.df_sche				
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	sche_ix				numeric(18,0)	not null								,		
	sche_no				varchar(20)												,
	sche_type			varchar(3)												,
	sche_period			numeric(5,0)											, 
	sche_int_pbl		varchar(1)												,
	sche_fr_date		date														,	
	sche_brk_pbl		varchar(1)												,
	sche_dep_amt		numeric(15,2)											,
	sche_mat_amt		numeric(15,2)											,
	sche_int_rt			numeric(12,2)											,
	sche_post_int_rt	numeric(12,2)											,
	sche_brk_rt_1		numeric(12,2)											,
	sche_brk_rt_2		numeric(12,2)											,	
	sche_brk_rt_3		numeric(12,2)											,
	depo_dr_ac_ix		numeric(18,0)											,
	depo_cr_ac_ix		numeric(18,0)											,
	intt_prov_ac_ix	numeric(18,0)											,
	intt_ac_ix			numeric(18,0)											,
	chbk_ac_ix			numeric(18,0)											,
	tds_ac_ix			numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	co_ix					numeric(18,0)											,
	notes					varchar(500)											,
	primary key	(sche_ix)														,		
	foreign key sc_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key sc_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,	
	foreign key sc_depo_dr_ac_fk (depo_dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key sc_depo_cr_ac_fk (depo_cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key sc_int_prov_ac_fk (intt_prov_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key sc_int_ac_fk (intt_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key sc_chbk_ac_fk (chbk_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key sc_tds_ac_fk (tds_ac_ix)	references min.df_ac (ac_ix)				
);	

grant all on min.df_sche to min_user		;	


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


//Customer Information ( For F.D. )

drop table	min.df_cust_fd		;

create table min.df_cust_fd	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	cust_ix				numeric(18,0)	not null								,
	cust_cd				varchar(50)												,
	cust_title			varchar(100)											,
	cust_address		varchar(200)											,
	cust_it_pan			varchar(100)											,
	cust_type			varchar(1)												,
	cust_tds_int		varchar(1)												,
	cust_tds_brk		varchar(1)												,
	cust_stat			varchar(50)												,
	cust_occu			varchar(50)												,
	cust_birth_dt		date														,
	cust_categ			varchar(20)												,
	cust_int_wr_type	varchar(1)												,
	co_ix					numeric(18,0)											,
	notes					varchar(500)											,
	is_broker			varchar(3)												,
	brok_rt_12m			numeric(12,2)											,	
	brok_rt_24m			numeric(12,2)											,	
	brok_rt_36m			numeric(12,2)											,	
	brok_rt_48m			numeric(12,2)											,	
	brok_rt_60m			numeric(12,2)											,
	tds_on_brk_basis	varchar(3)												,
	tds_on_brk_rt		numeric(12,2)											,
	primary key	(cust_ix)														,				
	foreign key cust_co_fk (co_ix)	references min.df_co (co_ix)			
);

grant all on min.df_cust_fd to min_user	;	


//Fixed Deposit Information

drop table	min.df_fd			;

create table min.df_fd					
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	fd_ix					numeric(18,0)											,		
	fd_docno				varchar(10)												,
	fd_docdt				date														,
	co_ix					numeric(18,0)											,
	sche_ix				numeric(18,0)											,
	fd_cust_ix_1		numeric(18,0)											,
	fd_cust_ix_2		numeric(18,0)											,
	fd_cust_ix_3		numeric(18,0)											,
	fd_nom_ix			numeric(18,0)											,
	fd_brok_ix			numeric(18,0)											,
	fd_period			numeric(5,0)											,
	fd_int_pbl			varchar(1)												,
	fd_amt				numeric(15,2)											,
	fd_chq_no			varchar(20)												,
	fd_chq_dt			date														,
	fd_chq_bank			varchar(100)											,
	fd_chq_ench_dt		date														,
	fd_due_dt			date														,
	fd_rep_dt			date														,
	fd_prev_dt			date														,
	fd_stat				varchar(1)												,
	fd_wrr_type			varchar(1)												,
	fd_int_amt			numeric(12,2)											,
	fd_mat_amt			numeric(15,2)											,
	fd_brok_type		varchar(1)												,		
	depo_dr_ac_ix		numeric(18,0)											,
	depo_cr_ac_ix		numeric(18,0)											,
	intt_prov_ac_ix	numeric(18,0)											,
	intt_ac_ix			numeric(18,0)											,
	chbk_ac_ix			numeric(18,0)											,
	tds_ac_ix			numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	notes					varchar(500)											,
	fapost_yn			char(1) 													,
	prev_fd_ix			numeric(18,0)											,
	fa_post_dt			date														,		
	form_15h_req		varchar(1)												,			
	form_15h_rcpt_dt	date														,
	is_brk_paybl		varchar(3)												,
	int_fr_dt			date														,
	brok_rt				numeric(12,2)											,	
	brok_amt				numeric(12,2)											,	
	brk_ac_ix			numeric(18,0)											,
	broker_ac_ix		numeric(18,0)											,
	brk_tds_ac_ix		numeric(18,0)											,
	tds_on_brk_rt		numeric(12,2)											,
	tds_on_brk_amt		numeric(12,2)											,	
	tds_on_int_basis	varchar(3)												,	
	form_15h_recvd		varchar(1)												,	
	brktds_ix			numeric(18,0)											,
	primary key	(fd_ix)															,
	foreign key fd_co_fk (co_ix)	references min.df_co (co_ix)		,
	foreign key fd_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,	
	foreign key fd_sche_ix (sche_ix)	references min.df_sche (sche_ix)		,
	foreign key fd_cu1_ix (fd_cust_ix_1)	references min.df_cust_fd (cust_ix)		,
	foreign key fd_cu2_ix (fd_cust_ix_2)	references min.df_cust_fd (cust_ix)		,
	foreign key fd_cu3_ix (fd_cust_ix_3)	references min.df_cust_fd (cust_ix)		,
	foreign key fd_nom_ix (fd_nom_ix)	references min.df_cust_fd (cust_ix)		,
	foreign key fd_brok_ix (fd_brok_ix)	references min.df_cust_fd (cust_ix)		,
	foreign key fd_depo_dr_ac_fk (depo_dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key fd_depo_cr_ac_fk (depo_cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key fd_int_prov_ac_fk (intt_prov_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key fd_int_ac_fk (intt_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key fd_chbk_ac_fk (chbk_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key fd_tds_ac_fk (tds_ac_ix)	references min.df_ac (ac_ix)				
);	

grant all on min.df_fd to min_user			;		

create index	fd_docno
	on	min.df_fd	(fd_docno)	;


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


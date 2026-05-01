// //  Tables For Investment Tracking System  // //


//Script Information

drop table	min.df_script		;

create table min.df_script			
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
	script_ix			numeric(18,0)	not null								,
	script_cd			varchar(20)												,
	script_title		varchar(100)											,
	script_uom			varchar(20)												,
	script_type			varchar(20)												,
	notes					varchar(500)											,
	row_stat				varchar(3)												,
	primary key	(script_ix)															
);	

grant all on min.df_script to min_user		;	



//Purchase/Sale Details

drop table min.tr_trade ;

create table min.tr_trade
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	trade_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	row_stat				varchar(3)												,
	primary key (trade_ix) 														,	
	foreign key th_co_fk (co_ix)	references min.df_co (co_ix)	
 );

grant all on min.tr_trade to min_user	;


drop table min.tr_trade_detl ;

create table min.tr_trade_detl
(
	trade_detl_ix		numeric(18,0)	not null								,
	trade_ix				numeric(18,0)											,
	slno					numeric(5,0)											,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	script_ix			numeric(18,0)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	pur_sal				varchar(3)												,
	wgt_rate				numeric(12,2)											,
	wgt_amt				numeric(12,2)											,
	lifo_rate			numeric(12,2)											,
	lifo_amt				numeric(12,2)											,
	fifo_rate			numeric(12,2)											,
	fifo_amt				numeric(12,2)											,
	row_stat				varchar(3)												,
	min_stat				varchar(50)												,	
	godown_ix			numeric(18,0)											,	
	int_days				numeric(12,0)											,	
	int_rt				numeric(12,2)											,	
	int_amt				numeric(12,2)											,
	stk_value			numeric(12,2)											,
	profit_loss			numeric(12,2)											,
	benefit_ix			numeric(18,0)											,	
	trn_ord				varchar(3)												,
	primary key (trade_detl_ix) 												,
	foreign key td_co_fk (co_ix)	references min.df_co (co_ix)					,	
	foreign key td_script_fk (script_ix)	references min.df_script (script_ix),	
	foreign key td_benefit_fk (benefit_ix)	references min.tr_benefit (benefit_ix)	
);

grant all on min.tr_trade_detl to min_user	;

////	foreign key td_master_fk (trade_ix)	references min.tr_trade (trade_ix)	,	



//Daily Transaction Details

drop table min.tr_daily ;

create table min.tr_daily
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	row_stat				varchar(3)												,
	primary key (daily_ix) 														,	
	foreign key dh_co_fk (co_ix)	references min.df_co (co_ix)	
 );

grant all on min.tr_daily to min_user	;


drop table min.tr_daily_detl ;

create table min.tr_daily_detl
(
	daily_detl_ix		numeric(18,0)	not null								,
	daily_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	script_ix			numeric(18,0)											,
	qnty					numeric(12,4)											,
	narr					varchar(500)											,
	pur_sal				varchar(3)												,
	high_rate			numeric(12,2)											,
	low_rate				numeric(12,2)											,
	clo_rate				numeric(12,2)											,
	row_stat				varchar(3)												,
	primary key (daily_detl_ix) 												,	
	foreign key dd_master_fk (daily_ix)	references min.tr_daily (daily_ix)	,	
	foreign key dd_co_fk (co_ix)	references min.df_co (co_ix)					,	
	foreign key dd_script_fk (script_ix)	references min.df_script (script_ix)	
);

grant all on min.tr_daily_detl to min_user	;


//Benefits Details ( Dividends, Bonus Issue, Rights Issue )

drop table min.tr_benefit ;

create table min.tr_benefit
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	benefit_ix			numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	benefit_ty			varchar(3)												,
	declare_dt			date														,	
	script_ix			numeric(18,0)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	rcvd_dt				date														,
	notes					varchar(500)											,
	primary key (benefit_ix) 														,	
	foreign key bn_co_fk (co_ix)	references min.df_co (co_ix)	
 );

grant all on min.tr_benefit to min_user	;

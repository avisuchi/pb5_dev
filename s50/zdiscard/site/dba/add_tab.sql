

drop table	min.tr_daily_trns		;

create table	min.tr_daily_trns						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_trns_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docdt					date														,
	docno					varchar(20)												,
	slno					numeric(5,0)											,
	purch_detl_ix		numeric(18,0)											,
	ac_ix					numeric(18,0)											,
	truck_no				varchar(20)												,
	item_ix				numeric(18,0)											,	
	qnty_cft				numeric(12,2)											,
	qnty					numeric(12,4)											,
	frgt_rate			numeric(12,2)											,
	frgt_amt				numeric(12,2)											,
	excise				numeric(12,2)											,
	octroi				numeric(12,2)											,
	oth_1_amt			numeric(12,2)											,
	oth_2_amt			numeric(12,2)											,
	tot_pmnt				numeric(12,2)											,
	net_rate_cft		numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (daily_trns_ix)			
);

grant all on min.tr_daily_trns	to min_user		;	


alter table	 min.tr_daily_trns	
	add foreign key dt_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_daily_trns	
	add foreign key dt_ac_fk (ac_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table	 min.tr_daily_trns	
	add foreign key dt_item_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;

alter table	 min.tr_daily_trns	
	add foreign key dt_pd_fk (purch_detl_ix)	
		references min.tr_purch_detl (purch_detl_ix)			
			on delete restrict	;

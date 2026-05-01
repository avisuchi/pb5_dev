
drop table	min.tr_act_bill		;

create table	min.tr_act_bill						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_bill_ix			numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	entry_date			date														,
	act_ix				numeric(18,0)											,
	location_ix			numeric(18,0)											,	
	bill_qnty			numeric(12,3)											,
	bill_date			date														,
	notes					varchar(200)											,	
	primary key (act_bill_ix)			
);

grant all on min.tr_act_bill	to min_user		;	


alter table	 min.tr_act_bill	
	add foreign key actbill_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_act_bill	
	add foreign key actbill_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.tr_act_bill	
	add foreign key actbill_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;


alter table	min.tr_act_bill	modify	bill_qnty		numeric(12,4)	;


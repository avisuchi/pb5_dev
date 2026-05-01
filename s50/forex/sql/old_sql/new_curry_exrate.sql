drop table	min.tr_currency_exrate
;

create table	min.tr_currency_exrate
(	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	exrt_ix				numeric(18,0)	not null								,
	exrate_ix			numeric(18,0)	not null								,
	currency_ix			numeric(18,0)	not null								,
	tc_cn					varchar(3)												,
	exrate_dt			datetime														,
	exrate_sale			numeric(8,3)											,
	exrate_purch		numeric(8,3)											,
	exrate_remit		numeric(8,3)											,
	exrate_unit			numeric(7,2)											,
	notes            	varchar(500)                  					,
	primary key	(exrt_ix)														,
	foreign key (exrate_ix) references min.df_currency_exrate(exrate_ix)		
);

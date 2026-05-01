//////////SQL For Supplimentory Billing


alter table	min.df_rate		
add	
(	
	sup_rate			numeric(12,5)		
);



//Supplimentory Billing Details

drop table 	min.tr_sup_bill ;	

create table 	min.tr_sup_bill
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	sup_bill_ix		numeric(18,0)	not null								,
	bill_ix			numeric(18,0)	not null								,
	co_ix				numeric(18,0)											,
   site_ix			numeric(18,0)											,
   billpt_ix		numeric(18,0) 											,
	docno				varchar(15)												,
   docdt				date 														,
   trip_from_dt	date														,
	trip_to_dt		date 														,
   cust_ix			numeric(18,0)											,
   fa_cust_ix		numeric(18,0) 											,
   fa_freight_ix	numeric(18,0)											,
   fa_ix				numeric(18,0) 											,
   adj_id			numeric(18,0)		 									,
   bill_amt			numeric(12,2)											,
   pb_ix				numeric(18,0)											,
   contract_ix		numeric(18,0)											,
	revision_ty		varchar(3)												,
	primary key (sup_bill_ix)												,
	foreign key bill_ix_fk (bill_ix)	references min.tr_bill (bill_ix)								,
	foreign key sup_bill_co_fk (co_ix)	references min.df_co (co_ix)								,
	foreign key sup_bill_billpt_fk (billpt_ix)	references min.df_billpt (billpt_ix)		,			
	foreign key sup_bill_contr_fk (contract_ix)	references min.df_contract (contract_ix)	,		
	foreign key sup_bill_cust_fk (cust_ix)	references min.df_cust (cust_ix)						,
	foreign key sup_bill_fa_fk (fa_ix)	references min.tr_fa (fa_ix)			
);

grant all on min.tr_sup_bill to min_user		;	

create index	sup_bill_adj_id
	on min.tr_sup_bill (adj_id ) ;


drop table	min.tr_sup_bill_detl	;

create table	min.tr_sup_bill_detl	
(	
	sup_bill_detl_ix	numeric(18,0)	not null								,
	sup_bill_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)	not null								,
	trip_ix				numeric(18,0)											,
 	rate_ix				numeric(18,0)											,
	distance				numeric(12,2)											,
  	qnty_billed			numeric(12,4)											,
	sup_rate				numeric(12,5)											,
   amt					numeric(12,2)											,
	vehicle_no			varchar(15)												,
	primary key	(sup_bill_detl_ix)											,
	foreign key sup_bill_detl_fk (sup_bill_ix)	references min.tr_sup_bill (sup_bill_ix)	,
	foreign key sup_bill_detl_rate_fk (rate_ix)	references min.df_rate (rate_ix)			
);   

grant all on min.tr_sup_bill_detl to min_user		;	


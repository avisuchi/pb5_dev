

drop table	min.ti_budg_var_exp		;

create table	min.ti_budg_var_exp						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	budg_var_exp_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	gen_date				date														,
	act_ix				numeric(18,0)											,
	act_budg_qnty		numeric(12,2)											,
	resou_ty_ix			numeric(18,0)											,
	item_gr_ix			numeric(18,0)											,
	item_type			varchar(3)												,
	item_ix				numeric(18,0)											,
	item_qty_reqd		numeric(12,4)											,
	item_qty				numeric(12,4)											,
	item_rate			numeric(12,2)											,
	item_amt				numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (budg_var_exp_ix)			
);

grant all on min.ti_budg_var_exp	to min_user		;	


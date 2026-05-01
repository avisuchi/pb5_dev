drop table min.tr_inv_detl
;
drop table min.tr_inv
;
create table min.tr_inv
(	min_uid 		varchar(50),
	min_mid		varchar(50),
	min_stat		varchar(50),
	
	inv_ix		numeric(18,0),
	co_ix			numeric(18,0) not null,
	cust_ix		numeric(18,0) not null,
	inv_no		varchar(50) not null,
	inv_dt		date not null,
	cust_name	varchar(100),
	cust_add		varchar(200),
	remarks		varchar(50),
	item_tot		numeric(8,2),
	Item_value	numeric(10,2),	
	net_amt		numeric(10,2),
	narration_1 varchar(50),
	narr_1_amt	numeric(8,2),
	adj_amt		numeric(8,2),
	chq_no		varchar(50),
	chq_dt		date,
	pb_ix			numeric(18,0),  
   fa_ix			numeric(18,0),
   adj_id		numeric(18,0),

	primary key (inv_ix),
	foreign key (cust_ix) references min.df_ac(ac_ix),
	foreign key (co_ix) references min.df_co(co_ix)	
)
;

create table min.tr_inv_detl
(	inv_ix		numeric(18,0),
	inv_detl_ix	numeric(18,0),
	slno			numeric(4,0),
	description	varchar(500),
	qnty			numeric(8,2),
	rate			numeric(8,2),
	amount		numeric(8,2),
	
	primary key (inv_detl_ix),
	foreign key (inv_ix) references min.tr_inv(inv_ix)
)
;

grant all on min.tr_inv to min_user
;
grant all on min.tr_inv_detl to min_user
;


//altering table min.tr_inv for including service charge

alter table min.tr_inv add
( sales_ac_ix numeric(18,0) ,
  svchg_ac_ix numeric(18,0)
);
grant all on min.tr_inv to min_user;
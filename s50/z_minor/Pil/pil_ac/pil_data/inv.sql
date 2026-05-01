drop table min.tr_inv_detl
;
drop table min.tr_inv
;
create table min.tr_inv
(	min_uid 		varchar(50),
	min_mid		varchar(50),
	min_stat		varchar(50),
	
	inv_ix		numeric(18,0),
	ac_ix			numeric(18,0) not null,
	co_ix			numeric(18,0) not null,
	inv_no		varchar(50) not null,
	inv_dt		date not null,
	chal_no		varchar(50),
	chal_dt		date,
	ord_no		varchar(50),
	ord_dt		date,
	station		varchar(50),
	lr_rr_no		varchar(50),
	lr_rr_dt		date,
	transpoter	varchar(50),
	freight		numeric(16,2),
	weight		numeric(8,2),
	qnty			numeric(10,0),
	party_bank	varchar(50),
	remarks		varchar(50),
	item_tot		numeric(8,2),
	Item_value	numeric(10,2),	
	net_amt		numeric(10,2),
	narration_1 varchar(50),
	narration_2 varchar(50),
	narration_3 varchar(50),
	narr_1_amt	numeric(8,2),
	narr_2_amt	numeric(8,2),
	narr_3_amt	numeric(8,2),
	adj_amt		numeric(8,2),
	adv_rec		numeric(8,2),
	pb_ix			numeric(18,0),  
   fa_ix			numeric(18,0),
   adj_id		numeric(18,0),

	primary key (inv_ix),
	foreign key (ac_ix) references df_ac(ac_ix),
	foreign key (co_ix) references df_co(co_ix)	
)
;

create table min.tr_inv_detl
(	inv_ix		numeric(18,0),
	inv_detl_ix	numeric(18,0),
	slno			numeric(4,0),
	description	varchar(500),
	qnty			numeric(8,2),
	qnty_um		varchar(15),
	rate			numeric(8,2),
	rate_um		varchar(15),
	amount		numeric(8,2),
	
	primary key (inv_detl_ix),
	foreign key (inv_ix) references tr_inv(inv_ix)
)
;

grant all on min.tr_inv to min_user
;
grant all on min.tr_inv_detl to min_user
;
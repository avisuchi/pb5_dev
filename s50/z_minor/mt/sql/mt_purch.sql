//drop table	min.tr_purc_order	;
//drop table	min.tr_purc_order_detl	;
//
//create table	min.tr_porder
//(	
//	min_uid			varchar(50)		not null		default current user	,
//	min_mid			varchar(50)													,
//	min_stat			varchar(50)													,
//	order_ix			numeric(18,0)	primary key								,
//	order_no			varchar(20)													,
//	order_dt			date															,
//	cust_ac_ix  	numeric(18,0)  not null
//						references 		min.df_ac(ac_ix)						,
//	co_ix				numeric(18,0)
//						references     min.df_co(co_ix)						,
//	over				varchar(1)													,
//	net_amt			numeric(12,2)												,
//	tot_qnty			numeric(18,4)		
//);
//
//grant all on	min.tr_porder	to	 min_user;
////
//

create table min.tr_porder_detl
(
min_uid			varchar(50)		not null		default current user	,
min_mid			varchar(50)													,
min_stat			varchar(50)													,
order_detl_ix	numeric(18,0)  primary key								,
order_ix			numeric(18,0)  not null
					references		min.tr_porder(order_ix)		,
item_ix			numeric(18,0)
					references 		min.df_item(item_ix)					,
item_ty_ix     numeric(18,0)	
					references		min.df_item_ty(item_ty_ix)			,
qnty				numeric(18,4)												,
dely_date		date															,
rate				numeric(12,2)												,
slno				numeric(7)													,
over				varchar(1)													,
narration		varchar(500)
);

grant all on	min.tr_porder_detl	to	 min_user;

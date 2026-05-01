drop table min.tr_order;
drop table min.tr_order_detl;
drop table min.tr_dely;
drop table min.tr_dely_detl;

create table	min.tr_order
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	order_ix			numeric(18,0)	primary key								,
	order_no			varchar(20)													,
	order_dt			date															,
	cust_ac_ix  	numeric(18,0)  not null
						references 		min.df_ac(ac_ix)						,
	co_ix				numeric(18,0)
						references     min.df_co(co_ix)						,
	over				varchar(1)													,
	net_amt			numeric(12,2)												,
	tot_qnty			numeric(18,4)		
);

grant all on	min.tr_order	to	 min_user;



create table min.tr_order_detl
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

grant all on	min.tr_order_detl	to	 min_user;


create table	min.tr_dely					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	dely_ix				numeric(18,0)	primary key					      ,
	co_ix					numeric(18,0)	not null	
							references min.df_co (co_ix)						,
	acyear_ix			numeric(18,0)	not null	
							references min.df_acyear (acyear_ix)			,
	dely_no				varchar(20)												,
	dely_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	tot_qnty				numeric(12,4)											,
	stax_ix				numeric(18,0)											,
	tot_gross_amt		numeric(12,2)											,
	stax_rate			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	tot_disc_amt		numeric(12,2)											,
	adj_desc				varchar(50)												,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	tot_net_amt			numeric(12,2)											,
	pb_ix					numeric(18,0)	
							references min.df_pb (pb_ix)						,
	dr_ac_ix				numeric(18,0)	not null	
							references min.df_ac (ac_ix)						,
	cr_ac_ix				numeric(18,0)	
							references min.df_ac (ac_ix)						,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	godown_ix			numeric(18,0)	
							references min.df_godown (godown_ix)			,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	order_ix 			numeric(18,0)
							references min.tr_order(order_ix)		
		
	);	
	
	grant all on	min.tr_dely	to	 min_user;

	create table	min.tr_dely_detl					
	(	
		dely_detl_ix			numeric(18,0)	primary key							,
		dely_ix					numeric(18,0)	not null
									references min.tr_dely (dely_ix)					,
		slno						numeric(5,0)											,
		item_ix					numeric(18,0)	
									references min.df_item (item_ix)					,
		item_ty_ix				numeric(18,0)	
									references min.df_item_ty (item_ty_ix)			,	
		order_detl_ix			numeric(18,0)
									references min.tr_order_detl(order_detl_ix)	,								
		item_desc				varchar(2000)											,
		item_uom					varchar(20)												,	
		item_nos					numeric(5,0)											,
		avg_qnty					numeric(12,4)											,
		qnty						numeric(12,4)											,
		rate						numeric(12,2)											,
		gross_amt				numeric(12,2)											,
		disc_rate				numeric(12,2)											,
		disc_amt					numeric(12,2)											,
		net_amt					numeric(12,2)											,
		narr						varchar(500)											,
		itld_ix					numeric(18,0)											
		
	);

	grant all on min.tr_dely_detl to min_user		;	



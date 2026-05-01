

//Customer Info.

drop table	min.df_customer	;

create table	min.df_customer					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	customer_ix			numeric(18,0)	not null								,
	customer_cd			varchar(20)												,
	customer_title		varchar(100)											,
	customer_addr		varchar(200)											,
	notes					varchar(500)											,
	primary key (customer_ix)													
);

grant all on min.df_customer to min_user		;	


//Sales Tax Info.

drop table	min.df_stax	;

create table	min.df_stax					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	stax_ix				numeric(18,0)	not null								,
	stax_cd				varchar(20)												,
	stax_title			varchar(100)											,
	stax_rate			numeric(12,2)											,
	notes					varchar(500)											,
	primary key (stax_ix)													
);

grant all on min.df_stax to min_user		;	


//Item Description Info.

drop table	min.df_itemdesc	;

create table	min.df_itemdesc					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	itemdesc_ix			numeric(18,0)	not null								,
	itemdesc_cd			varchar(50)												,
	itemdesc_1			varchar(500)											,
	itemdesc_2			varchar(500)											,
	notes					varchar(500)											,
	primary key (itemdesc_ix)													
);

grant all on min.df_itemdesc to min_user		;	


//Sale Contract Details

drop table	min.tr_contract	;

create table	min.tr_contract					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	contract_ix			numeric(18,0)	not null								,
	contract_no			varchar(20)												,
	contract_dt			date														,
	co_ix					numeric(18,0)											,
	customer_ix			numeric(18,0)											,
	broker_ix			numeric(18,0)											,
	stax_ix				numeric(18,0)											,
	int_rt				numeric(12,2)											,
	no_of_pkge			numeric(12,2)											,
	pkge_unit			varchar(20)												,
	pkge_size			numeric(12,2)											,
	pkge_size_unit		varchar(20)												,
	qnty					numeric(12,2)											,
	unit					varchar(20)												,
	docu_desc1			varchar(500)											,
	docu_desc2			varchar(500)											,
	contract_rt			numeric(12,2)											,
	contract_rt_unit	numeric(12,2)											,
	gross_amt			numeric(12,2)											,
	prod_desc			varchar(100)											,
	cess_desc			varchar(200)											,
	cess_rt				numeric(12,2)											,
	cess_qnty			numeric(12,2)											,
	cess_unit			varchar(20)												,
	cess_amt				numeric(12,2)											,
	stax_desc			varchar(200)											,
	stax_rt				numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	consg_yn				varchar(1)												,
	notes					varchar(500)											,
	itemdesc_ix			numeric(18,0)											,
	primary key (contract_ix)													,	
	foreign key ct_co_fk (co_ix)	references min.df_co (co_ix)		,		
	foreign key ct_cu_fk (customer_ix)	references min.df_customer (customer_ix)	,		
	foreign key ct_brok_fk (broker_ix)	references min.df_broker (broker_ix)		,		
	foreign key ct_stax_fk (stax_ix)	references min.df_stax (stax_ix)			
);

grant all on min.tr_contract to min_user		;	


//Proforma Invoice Details

drop table	min.tr_prof_inv	;

create table	min.tr_prof_inv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	prof_inv_ix			numeric(18,0)	not null								,
	prof_inv_no			varchar(20)												,
	prof_inv_dt			date														,
	co_ix					numeric(18,0)											,
	customer_ix			numeric(18,0)											,
	broker_ix			numeric(18,0)											,
	stax_ix				numeric(18,0)											,
	contract_ix			numeric(18,0)											,
	contract_dt			date														,
	int_rt				numeric(12,2)											,
	no_of_pkge			numeric(12,2)											,
	pkge_unit			varchar(20)												,
	pkge_size			numeric(12,2)											,
	pkge_size_unit		varchar(20)												,
	qnty					numeric(12,2)											,
	unit					varchar(20)												,
	docu_desc1			varchar(500)											,
	docu_desc2			varchar(500)											,
	contract_rt			numeric(12,2)											,
	contract_rt_unit	numeric(12,2)											,
	gross_amt			numeric(12,2)											,
	prod_desc			varchar(100)											,
	cess_desc			varchar(200)											,
	cess_rt				numeric(12,2)											,
	cess_qnty			numeric(12,2)											,
	cess_unit			varchar(20)												,
	cess_amt				numeric(12,2)											,
	stax_desc			varchar(200)											,
	stax_rt				numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	chal_no				varchar(20)												,
	chal_dt				date														,
	consg_yn				varchar(1)												,
	consg_desc			varchar(1000)											,
	notes					varchar(500)											,
	itemdesc_ix			numeric(18,0)											,
	primary key (prof_inv_ix)													,	
	foreign key pinv_co_fk (co_ix)	references min.df_co (co_ix)	,		
	foreign key pinv_cu_fk (customer_ix)	references min.df_customer (customer_ix)		,		
	foreign key pinv_brok_fk (broker_ix)	references min.df_broker (broker_ix)			,		
	foreign key pinv_stax_fk (stax_ix)	references min.df_stax (stax_ix)						,			
	foreign key pinv_contr_fk (contract_ix)	references min.tr_contract (contract_ix)			
);

grant all on min.tr_prof_inv to min_user		;	


//Invoice Details

drop table	min.tr_inv	;

create table	min.tr_inv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inv_ix				numeric(18,0)	not null								,
	inv_no				varchar(20)												,
	inv_dt				date														,
	co_ix					numeric(18,0)											,
	prof_inv_ix			numeric(18,0)											,
	customer_ix			numeric(18,0)											,
	broker_ix			numeric(18,0)											,
	stax_ix				numeric(18,0)											,
	contract_ix			numeric(18,0)											,
	contract_dt			date														,
	int_rt				numeric(12,2)											,
	no_of_pkge			numeric(12,2)											,
	pkge_unit			varchar(20)												,
	pkge_size			numeric(12,2)											,
	pkge_size_unit		varchar(20)												,
	qnty					numeric(12,2)											,
	unit					varchar(20)												,
	docu_desc1			varchar(500)											,
	docu_desc2			varchar(500)											,
	contract_rt			numeric(12,2)											,
	contract_rt_unit	numeric(12,2)											,
	gross_amt			numeric(12,2)											,
	prod_desc			varchar(100)											,
	cess_desc			varchar(200)											,
	cess_rt				numeric(12,2)											,
	cess_qnty			numeric(12,2)											,
	cess_unit			varchar(20)												,
	cess_amt				numeric(12,2)											,
	stax_desc			varchar(200)											,
	stax_rt				numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	chal_no				varchar(20)												,
	chal_dt				date														,
	consg_yn				varchar(1)												,
	consg_desc			varchar(1000)											,
	notes					varchar(500)											,
	itemdesc_ix			numeric(18,0)											,
	primary key (inv_ix)															,		
	foreign key inv_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key inv_pi_fk (prof_inv_ix)	references min.tr_prof_inv (prof_inv_ix)		,	
	foreign key inv_cu_fk (customer_ix)	references min.df_customer (customer_ix)		,		
	foreign key inv_brok_fk (broker_ix)	references min.df_broker (broker_ix)			,		
	foreign key inv_stax_fk (stax_ix)	references min.df_stax (stax_ix)					,	
	foreign key inv_contr_fk (contract_ix)	references min.tr_contract (contract_ix)			
);

grant all on min.tr_inv to min_user		;	

	
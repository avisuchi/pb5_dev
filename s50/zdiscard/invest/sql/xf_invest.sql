
//Script Information

drop table	min.xf_script		;

create table min.xf_script			
(	
	script_ix			numeric(18,0)	not null								,
	script_cd			varchar(20)												,
	script_title		varchar(100)											,
	script_uom			varchar(20)												,
	script_type			varchar(20)												,
	notes					varchar(500)											,
	row_stat				varchar(3)													
);	

grant all on min.xf_script to min_user		;	


drop table min.xf_trade_detl ;

create table min.xf_trade_detl
(
	trade_detl_ix		numeric(18,0)	not null								,
	trade_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,	
	docno					varchar(20)												,
	docdt					date														,
	script_ix			numeric(18,0)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	pur_sal				varchar(3)												,	
	row_stat				varchar(3)												,											
);

grant all on min.xf_trade_detl to min_user	;



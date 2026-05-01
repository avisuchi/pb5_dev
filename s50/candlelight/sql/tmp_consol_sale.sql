drop table min.tmp_consol_sale ;

create table min.tmp_consol_sale
(	
	session_id				numeric(18,0)			not null	,
	heading					varchar(100)						,
	descp						varchar(100)						,
	prd						varchar(100)						,
	pos						varchar(3)							,
	ty							varchar(3)							,
	pax						numeric(18,0)						,
	gr_amt					numeric(18,2)						,
	disc_amt					numeric(18,2)						,
	stax_amt					numeric(18,2)						,
	surch_amt				numeric(18,2)						,
	itax_amt					numeric(18,2)						,
	net_amt					numeric(18,2)						,
	no_days					numeric(7)							
) ;

grant all on min.tmp_consol_sale to min_user ;
	
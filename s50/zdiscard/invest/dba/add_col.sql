// Columns To Be Added
// ===================
	

////25th july 2002

//alter table	min.tr_trade_detl				
//add	
//(	
//	min_stat				varchar(50)												,	
//	godown_ix			numeric(18,0)							
//);	

//alter table	min.tr_trade_detl				
//add	
//(	
//	int_days				numeric(12,0)											,	
//	int_rt				numeric(12,2)											,	
//	int_amt				numeric(12,2)											
//);	

//alter table	min.tr_trade_detl				
//add	
//(	
//	stk_value			numeric(12,2)											,
//	profit_loss			numeric(12,2)											
//);	

//alter table	min.tr_trade_detl				
//add	
//(	
//	benefit_ix			numeric(18,0)												
//);	
//
//alter table min.tr_trade_detl
//	add foreign key td_benefit_fk (benefit_ix)	
//		references min.tr_benefit (benefit_ix)	
//;


alter table	min.tr_trade_detl				
add	
(	
	trn_ord				varchar(3)								
);	

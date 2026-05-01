alter table		min.tr_prof_bill	
add	
(	
	disc_rate			numeric(5,2)					,
	disc_amt				numeric(12,2)					
	
);	

alter table		min.tr_prof_bill_detl		
add	
(	
	unit					varchar(20)						,	
	disc_yn				varchar(3)		
);	
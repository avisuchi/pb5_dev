// Columns To Be Added
// ===================


////15th apr 2003
//		
//alter table	min.tr_fa_detl				
//add	
//(	
//	job_ix				numeric(18,0)		
//);		
//
//
//alter table min.tr_fa_detl
//	add foreign key fd_job_fk (job_ix)	
//		references min.tr_job (job_ix)
//;



////18th apr 2003
//		
//alter table	min.tr_job				
//add	
//(	
//	empty_container_ret_on				varchar(50)		
//);		



////29th apr 2003
//		
//alter table	min.tr_job				
//modify		insu_rate		numeric(12,4)		
//;		



//30th apr 2003
		
create unique index 	jobno_acyr_co		
	on	min.tr_job	( job_no, acyear_ix, co_ix )	;



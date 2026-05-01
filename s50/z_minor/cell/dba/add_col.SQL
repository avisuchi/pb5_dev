// Columns To Be Added
// ===================



////	29th Oct 2003

alter table	min.df_item				
add	
(	
	item_group_desc			varchar(100)		
);		


////==================================================


//drop index idno_rcpt_i5	;
//
//create unique index idno_rcpt_i5 on min.tr_idno_rcpt (co_ix, item_idno, item_idno_ext)	;
//

		
//alter table	min.df_item				
//add	
//(	
//	idno_yn			varchar(1)		
//);		
//
//alter table	min.tr_inv				
//add	
//(	
//	doc_type				varchar(3)		
//);		


//drop index 	inv_no_co_acyr_ix		;
//
//
//create unique index 	invno_docty_acyr_co_ix		
//	on	min.tr_inv	( inv_no, doc_type, acyear_ix, co_ix )	;


//alter table	min.tr_purch				
//add	
//(	
//	ac_docno				varchar(20)												,
//	ac_docdt				date														
//);		


//alter table	min.tr_idno_rcpt				
//add	
//(	
//	item_idno_ext		varchar(3)			
//);		
//

//drop index idno_rcpt_i5	;
//
//create unique index idno_rcpt_i5 on min.tr_idno_rcpt (item_idno, item_idno_ext)	;




//////////////////////////////////////////////////////////////////
////alter table	min.tr_inv				
////add	
////(	
////	godown_ix			numeric(18,0)	
////);		
////
////alter table min.tr_inv
////	add foreign key inv_gd_fk (godown_ix)	
////		references min.df_godown (godown_ix)
////;
////
////
////alter table	min.tr_idno_rcpt				
////add	
////(	
////	co_ix			numeric(18,0)	
////);		
////
////alter table	min.tr_idno_issu				
////add	
////(	
////	co_ix			numeric(18,0)	
////);		
////
////
////alter table min.tr_idno_issu
////	add foreign key is_ir_fk (idno_rcpt_ix)	
////		references min.tr_idno_rcpt (idno_rcpt_ix)
////;
//////////////////////////////////////////////////////////////////

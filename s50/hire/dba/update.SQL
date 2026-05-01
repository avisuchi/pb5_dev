

//update	min.df_cust_ty	
//set		cust_ty_cd = 'I1' 	
//where 	cust_ty_cd = 'I 1'
//;	
//
//commit ;	


//create unique index 	ac_cd_co_ix		
//	on	min.df_ac	( ac_cd, co_ix )	;
//
//create unique index 	agr_no_co_ix		
//	on	min.tr_agrmnt	( agrmnt_no, co_ix )	;		


////4th April 2001
//
//update	min.df_fd	
//set		fa_post_dt	= fd_docdt		
//where		fapost_yn = 'Y'	
//;	
//
//commit ;



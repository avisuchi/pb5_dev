//alter table min.df_ac		 
//add 
//(	
//	location				varchar(20) 				
//);


//alter table min.df_ac				 
//add 
//(	
//    ac_categ_ix         numeric(18,0)    	
//);
//
//
//alter table min.df_acsl_gr		 
//add 
//(	
//    ac_categ_ix         numeric(18,0)    	
//);


//alter table min.df_item		 
//add 
//(	
//    fix_val_yn         varchar(3)    	
//);



//ON	10th.OCT'2000 	

alter table min.tr_issue		 
add 
(	
    pb_ix         numeric(18,0)		    	
);


alter table min.tr_pymnt		 
add 
(	
    fa_post_yn         varchar(1)		    	
);

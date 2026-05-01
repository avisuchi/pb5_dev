

//alter table min.tr_fa		 
//add 
//(	
//    acyear_ix         numeric(18,0)		    	
//);


//alter table min.df_ac		 
//add 
//(	
//    acsl_gr_ix         numeric(18,0)		    	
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


//alter table 	min.df_stax				
//add	
//(
//	stax_categ		varchar(20)												,
//	stax_form_no	varchar(20)												,
//	col_no			numeric(3,0)												
//);


//alter table min.tr_sale_reg add(s_p_type char(1));
//update  min.tr_sale_reg
//set s_p_type = 'S'
//where s_p_type is null ;	


//alter table	min.tr_sale_reg	
//add	
//(		
//	col_1_drcr		varchar(3)												,
//	col_2_drcr		varchar(3)												,
//	col_3_drcr		varchar(3)												,
//	col_4_drcr		varchar(3)												,
//	col_5_drcr		varchar(3)												,
//	col_6_drcr		varchar(3)												,
//	col_7_drcr		varchar(3)												,
//	col_8_drcr		varchar(3)												,
//	col_9_drcr		varchar(3)												
//);
//
//update	min.tr_sale_reg, min.df_slrg				
//set		min.tr_sale_reg.col_1_drcr = min.df_slrg.col_1_drcr,
//			min.tr_sale_reg.col_2_drcr = min.df_slrg.col_2_drcr,
//			min.tr_sale_reg.col_3_drcr = min.df_slrg.col_3_drcr,
//			min.tr_sale_reg.col_4_drcr = min.df_slrg.col_4_drcr,
//			min.tr_sale_reg.col_5_drcr = min.df_slrg.col_5_drcr,
//			min.tr_sale_reg.col_6_drcr = min.df_slrg.col_6_drcr,
//			min.tr_sale_reg.col_7_drcr = min.df_slrg.col_7_drcr,
//			min.tr_sale_reg.col_8_drcr = min.df_slrg.col_8_drcr,
//			min.tr_sale_reg.col_9_drcr = min.df_slrg.col_9_drcr			
//where		min.tr_sale_reg.slrg_ix = min.df_slrg.slrg_ix		
//;		
// 
//commit ;


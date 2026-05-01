select	("min"."df_cust_group"."cust_group_name") as cust_cd,   
         ("min"."df_qlty_group"."qlty_group_title") as qlty_group_title, 
         sum(isnull("min"."tr_inv_item"."inv_item_qnty",0))  inv_item_qnty	

from		"min"."df_cust",   
         "min"."df_cust_group",   
         "min"."df_qlty",   
         "min"."df_qlty_group",   
         "min"."tr_inv",   
         "min"."tr_inv_item"  	

where		( "min"."df_cust_group"."cust_group_ix" = "min"."df_cust"."cust_group_ix" )
and		( "min"."tr_inv"."cust_ix" = "min"."df_cust"."cust_ix" )		
and		( "min"."tr_inv"."inv_ix" = "min"."tr_inv_item"."inv_ix" ) 		
and		( "min"."tr_inv_item"."qlty_ix" = "min"."df_qlty"."qlty_ix" ) 	
and		( "min"."df_qlty"."qlty_group_ix" = "min"."df_qlty_group"."qlty_group_ix" )   
and		( "min"."tr_inv"."inv_dt" >= date(:arg_fr_date) or :arg_fr_date is null )   
and		( "min"."tr_inv"."inv_dt" <= date(:arg_to_date) or :arg_to_date is null )   
         
group by	"min"."df_qlty_group"."qlty_group_title",		 
			"min"."df_cust_group"."cust_group_name"	   
         
order by	1, 2 asc			

;



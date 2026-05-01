   SELECT 2 AS row_ty,
			 ("min"."tr_fa"."fa_date") as fa_date,
			 ("min"."tr_fa"."ref_no") as ref_no,
			 "min"."tr_fa_detl"."fa_ix" as fa_ix,             
          "min"."tr_fa_detl"."ac_ix" as ac_ix,  
			 ("min"."df_pb"."pb_cd") as pb_cd,
          ("min"."df_ac"."ac_cd") as ac_cd, 
          ("min"."df_ac"."ac_title") as ac_title,           
          ("min"."tr_fa_detl"."drcr") as drcr,   
          ("min"."tr_fa_detl"."amt") as amt, 
          ( "min"."tr_fa_detl"."narration" ) narration,         
          ( "min"."tr_fa_detl"."cq_no") as cq_no            
     FROM "min"."tr_fa_detl",   
          "min"."tr_fa",   
          "min"."df_ac",   
          "min"."df_pb",           
          ( select "min"."tr_fa_detl"."fa_ix"
              from "min"."tr_fa_detl"
				where ("min"."tr_fa_detl"."ac_ix" = :arg_ac_ix, 1)
				) as ac_fa
    WHERE ( "min"."tr_fa"."fa_ix" = "min"."tr_fa_detl"."fa_ix" ) and  
          ( "min"."df_ac"."ac_ix" = "min"."tr_fa_detl"."ac_ix" ) and  
          ( "min"."df_pb"."pb_ix" = "min"."tr_fa"."pb_ix" ) and          
          ( "min"."tr_fa_detl"."ac_ix" <> :arg_ac_ix ) and
          ( "min"."tr_fa_detl"."fa_ix" = ac_fa.fa_ix, 1 ) and			   
          ( "min"."tr_fa"."fa_date" >= IsNull( date( :arg_from_date ), "min"."tr_fa"."fa_date" ) ) and  
          ( "min"."tr_fa"."fa_date" <= IsNull( date( :arg_to_date ), "min"."tr_fa"."fa_date" ) ) 
    
   UNION ALL

   SELECT 1 as row_ty,
			 date( :arg_from_date ) as fa_date,
			 dateformat( :arg_from_date, 'dd/mm/yy' ) as ref_no,
			 Null as fa_ix,
			 "min"."tr_fa_detl"."ac_ix" as ac_ix, 
			 '' as pb_cd,			   
			 max( "min"."df_ac"."ac_cd" ) as ac_cd,
			 'Opening Balance b/f:' as ac_title,   
          Null as drcr,   
          ( sum( "min"."tr_fa_detl"."amt" ) * -1 ) as amt,   
          Null as narration,   
          Null as cq_no			  
     FROM "min"."tr_fa_detl",   
          "min"."tr_fa",   
          "min"."df_ac",   
          "min"."df_pb"  
    WHERE ( "min"."tr_fa"."fa_ix" = "min"."tr_fa_detl"."fa_ix" ) and  
          ( "min"."df_ac"."ac_ix" = "min"."tr_fa_detl"."ac_ix" ) and  
          ( "min"."df_pb"."pb_ix" = "min"."tr_fa"."pb_ix" ) and            
          ( "min"."tr_fa_detl"."ac_ix" = :arg_ac_ix, 1 ) and  
          ( "min"."tr_fa"."fa_date" < IsNull( date( :arg_from_date ), "min"."tr_fa"."fa_date" ) )  
 GROUP BY ac_ix
   HAVING amt <> 0 
 ORDER BY 1, 2, 3, 4
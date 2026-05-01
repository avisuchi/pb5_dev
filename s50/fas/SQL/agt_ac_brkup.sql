   SELECT max( ag4.ac_title ) as descp,
          max( ac4.agent_title ) as acgr_title,
			 sum( "min"."tr_fa_detl"."amt" ) as amt
     FROM "min"."tr_fa",   
          "min"."tr_fa_detl",
	 		 "min"."df_agent" ac4,
			 "min"."df_ac" ag4
    WHERE ( "min"."tr_fa_detl"."fa_ix" = "min"."tr_fa"."fa_ix" ) and  
          ( "min"."tr_fa_detl"."ac_ix" = ac4.ac_ix ) and
			 ( ac4.ac_ix = ag4.ac_ix ) and
         ( "min"."tr_fa"."fa_date" >= date('2000-09-01'),0.1 ) AND  
         ( "min"."tr_fa"."fa_date" <= date('2000-11-10') )     
 GROUP BY ac4.acsl_gr_ix,
			 ac4.ac_ix

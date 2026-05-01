  SELECT 'allot' as row_type,
			1 as row_pos,
         "MIN"."TR_GNB_RJOB_ALLOT"."SLNO"  as 	slno,
			"MIN"."DF_GNB_LABR"."LABR_CD" as    	cd_1,   
			"MIN"."DF_GNB_LABR"."LABR_TITLE" as 	title_1,   
         "MIN"."DF_GNB_MECH"."MECH_TITLE" as 	title_2,   
         "MIN"."TR_GNB_RJOB_ALLOT"."ALLOT_DTM" 	as dtm_1,   
         "MIN"."TR_GNB_RJOB_ALLOT"."ESTM_HRS"  	as ,   
         "MIN"."TR_GNB_RJOB_ALLOT"."RJOB_ALLOT_IX",   
         "MIN"."DF_GNB_ROLE"."ROLE_CD"   
    FROM "MIN"."TR_GNB_RJOB_ALLOT",   
         "MIN"."TR_GNB_RJOB_LABR",   
         "MIN"."DF_GNB_LABR",   
         "MIN"."DF_GNB_MECH",   
         "MIN"."DF_GNB_ROLE",
			( select   	w.rjob_labr_ix,
							wm.mech_title,
						  	wr.role_title,
						  	sum( w.hrs ) as hrs,
						  	max( w.stat ) as stat
				from		min.tr_gnb_rjob_work w,
							min.df_gnb_mech wm,
							min.df_gnb_role wr
				where		w.mech_ix = wm.mech_ix(+)
				  and 	w.role_ix = wr.role_ix(+)
				  and		w.rjob_ix = :arg_rjob_ix
				group by	w.rjob_labr_ix,
							wm.mech_title,
							wr.role_title
				) 

						  

   WHERE ( MIN.tr_gnb_rjob_labr.rjob_labr_ix (+) = MIN.tr_gnb_rjob_allot.rjob_labr_ix) and  
         ( MIN.df_gnb_labr.labr_ix (+) = MIN.tr_gnb_rjob_labr.labr_ix) and  
         ( MIN.df_gnb_mech.mech_ix (+) = MIN.tr_gnb_rjob_allot.mech_ix) and  
         ( MIN.df_gnb_role.role_ix (+) = MIN.tr_gnb_rjob_allot.role_ix) and  
         ( ( MIN."TR_GNB_RJOB_ALLOT"."RJOB_IX" = :arg_rjob_ix ) )    
  union all
  SELECT 'req' as row_type,
			2 as row_pos,
         "MIN"."TR_GNB_RJOB_REQ"."SLNO" as slno,   
			"MIN"."DF_ITEM"."ITEM_TITLE",   
         "MIN"."TR_GNB_RJOB_REQ"."REQ_DTM",   
         "MIN"."TR_GNB_RJOB_REQ"."QNTY",   
         "MIN"."TR_GNB_RJOB_REQ"."IS_CANC",   
         "MIN"."TR_GNB_RJOB_REQ"."RJOB_REQ_IX",   
         "MIN"."TR_GNB_RJOB_REQ"."RJOB_IX",   
         "MIN"."DF_ITEM"."ITEM_CD",   
         "MIN"."TR_GNB_RJOB_REQ"."ITEM_IX"  
    FROM "MIN"."TR_GNB_RJOB_REQ",   
         "MIN"."DF_ITEM"  
   WHERE ( min.df_item.item_ix (+) = min.tr_gnb_rjob_req.item_ix) and  
         ( ( MIN."TR_GNB_RJOB_REQ"."RJOB_IX" = :arg_rjob_ix ) )    

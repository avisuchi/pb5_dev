
update min.tr_gnb_rjob_labr labr set notes = null;

update min.tr_gnb_rjob_labr labr 
set labr.notes = ( SELECT "MIN"."DF_GNB_LABR_HRS"."OUR_HRS"  
						 FROM "MIN"."DF_GNB_CHAS",   
								"MIN"."DF_GNB_LABR_HRS",   
								"MIN"."DF_GNB_MODEL",   
								"MIN"."DF_GNB_MODELGRP",   
								"MIN"."DF_GNB_RJOB",   
								"MIN"."TR_GNB_RJOB_LABR"  
						WHERE ( "MIN"."DF_GNB_MODEL"."MODEL_IX" = "MIN"."DF_GNB_CHAS"."MODEL_IX" ) and  
								( "MIN"."DF_GNB_MODELGRP"."MODELGRP_IX" = "MIN"."DF_GNB_MODEL"."MODELGRP_IX" ) and  
								( "MIN"."DF_GNB_MODELGRP"."MODELGRP_IX" = "MIN"."DF_GNB_LABR_HRS"."MODELGRP_IX" ) and  
								( "MIN"."DF_GNB_RJOB"."CHAS_IX" = "MIN"."DF_GNB_CHAS"."CHAS_IX" ) and  
								( "MIN"."TR_GNB_RJOB_LABR"."RJOB_IX" = "MIN"."DF_GNB_RJOB"."RJOB_IX" ) and
								( "MIN"."TR_GNB_RJOB_LABR"."LABR_IX" = "MIN"."DF_GNB_LABR_HRS"."LABR_IX") and
								( labr.rjob_labr_ix = "MIN"."TR_GNB_RJOB_LABR".rjob_labr_ix) );


Commit ;
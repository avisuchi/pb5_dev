CREATE VIEW VTR_SPBL_CP_OF_WARR_LIST(CUST_IX, SPBL_DT, ITEM_IX,TOT_VAL) AS
 SELECT "MIN"."TR_PT_SPBL"."CUST_IX",   
         "MIN"."TR_PT_SPBL"."SPBL_DATE",   
         "MIN"."TR_PT_SPBL_DETL"."ITEM_IX",   
           MIN."TR_PT_SPBL_DETL"."QNTY" * nvl( MIN."DF_PT_SP_RT"."SP_RATE",0) 
    FROM "MIN"."DF_PT_CUST",   
         "MIN"."DF_PT_SP_RT",   
         "MIN"."TR_PT_SPBL",   
         "MIN"."TR_PT_SPBL_DETL"  
   WHERE ( "MIN"."DF_PT_CUST"."CUST_IX" = "MIN"."TR_PT_SPBL"."CUST_IX" ) and  
         ( "MIN"."DF_PT_SP_RT"."ITEM_IX" = "MIN"."TR_PT_SPBL_DETL"."ITEM_IX" ) and  
         ( "MIN"."TR_PT_SPBL"."SPBL_IX" = "MIN"."TR_PT_SPBL_DETL"."SPBL_IX" ) and  
         (  MIN."DF_PT_CUST"."CUST_TYPE" = 'D' ) AND  
         ( MIN."DF_PT_SP_RT"."SP_RT_TYPE" = 'C' ) AND  
         ( MIN."TR_PT_SPBL"."SP_RT_TYPE" = 'W' ) AND  
         ( MIN."DF_PT_SP_RT"."FROM_DT" <= MIN."TR_PT_SPBL"."SPBL_DATE" ) ;  

grant all on  VTR_SPBL_CP_OF_WARR_LIST to min_user; 
 
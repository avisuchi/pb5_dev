CREATE VIEW min.vdf_acgr AS
SELECT "DF_ACGR_A"."ACGR_TITLE" as acgr_title_1,
         "DF_ACGR_A"."PRINT_POS" as  acgr_prpos_1,
         "DF_ACGR_B"."ACGR_TITLE" as acgr_title_2,
         "DF_ACGR_B"."PRINT_POS" as  acgr_prpos_2,
         "DF_ACGR_C"."ACGR_TITLE" as acgr_title_3,
         "DF_ACGR_C"."PRINT_POS" as  acgr_prpos_3,
         "DF_ACGR_D"."ACGR_TITLE" as acgr_title_4,
         "DF_ACGR_D"."PRINT_POS" as  acgr_prpos_4,
         "DF_ACGR_E"."ACGR_TITLE" as acgr_title_5,
         "DF_ACGR_E"."PRINT_POS" as  acgr_prpos_5,
         "MIN"."DF_AC"."AC_CD",
         "MIN"."DF_AC"."AC_TITLE",
         "DF_ACGR_A"."ROOT_ACGR_IX",
         "DF_ACGR_E"."SUBLEG_FLG",
         "DF_ACGR_A"."ALL_AC_REQD",
         "DF_ACGR_F"."ACGR_IX",
         "MIN"."DF_AC"."AC_IX",
         ( "DF_ACGR_A"."ROOT_ACGR_IX"||
          to_char( "DF_ACGR_A"."PRINT_POS" , '0000' )||
          to_char( "DF_ACGR_B"."PRINT_POS" , '0000' )||
          to_char( "DF_ACGR_C"."PRINT_POS" , '0000' )||
          to_char( "DF_ACGR_D"."PRINT_POS" , '0000' )||
          to_char( "DF_ACGR_E"."PRINT_POS" , '0000' ) ) as pr_order
    FROM MIN."DF_ACGR" "DF_ACGR_A",
         MIN."DF_ACGR" "DF_ACGR_B",
         MIN."DF_ACGR" "DF_ACGR_C",
         MIN."DF_ACGR" "DF_ACGR_D",
         MIN."DF_ACGR" "DF_ACGR_E",
         MIN."DF_ACGR" "DF_ACGR_F",
         "MIN"."DF_AC"
   WHERE ( "DF_ACGR_A"."ACGR_IX" = "DF_ACGR_B"."PAR_ACGR_IX" ) and
         ( "DF_ACGR_B"."ACGR_IX" = "DF_ACGR_C"."PAR_ACGR_IX" ) and
         ( "DF_ACGR_C"."ACGR_IX" = "DF_ACGR_D"."PAR_ACGR_IX" ) and
         ( "DF_ACGR_D"."ACGR_IX" = "DF_ACGR_E"."PAR_ACGR_IX" ) and
         ( "DF_ACGR_E"."ACGR_IX" = "DF_ACGR_F"."PAR_ACGR_IX" ) and
         ( "DF_ACGR_F"."AC_IX" = "MIN"."DF_AC"."AC_IX" ) and
         ( ( "DF_ACGR_A"."ACGR_TYPE" = '0' ) AND
         ( "DF_ACGR_B"."ACGR_TYPE" = '1' ) AND
         ( "DF_ACGR_C"."ACGR_TYPE" = '2' ) AND
         ( "DF_ACGR_D"."ACGR_TYPE" = '3' ) AND
         ( "DF_ACGR_E"."ACGR_TYPE" = '4' ) AND
         ( "DF_ACGR_F"."AC_IX" is not null ) );

ALTER TABLE MIN."TR_PT_LC_FA_DETL"
       ADD ("CQ_NO" VARCHAR2(20),
       "CQ_CLG_DT" DATE);

 

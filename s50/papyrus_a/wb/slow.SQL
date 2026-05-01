/*** Retrieve - dw_master    TimeStamp: 29/01/2004 20:08:00:94 ***/
  SELECT  min.tr_inv.inv_ix ,           min.tr_inv.inv_no ,           min.tr_inv.inv_dt ,           min.tr_inv.inv_inc_rate ,           min.tr_inv.inv_inc_amt ,           min.tr_inv.inv_cd_rate ,           min.tr_inv.inv_cd_amt ,           min.tr_inv.inv_st_rate ,           min.tr_inv.inv_st_amt ,           min.tr_inv.inv_cst_rate ,           min.tr_inv.inv_cst_amt ,           min.tr_inv.inv_ro_amt ,           min.tr_inv.inv_nett_amt ,           min.tr_inv.min_stat ,           min.tr_inv.min_mid ,           min.tr_inv.inv_due_dt ,           min.tr_inv.aradj_ix ,           min.tr_inv.aradj_type ,           min.tr_inv.co_ix ,           min.tr_inv.acyear_ix ,           min.tr_inv.narration ,           min.tr_inv.st_ix ,           min.tr_inv.dely_ix ,           min.tr_inv.cust_ix ,           min.tr_inv.godown_ix ,           min.tr_inv.pb_ix ,           min.tr_inv.fa_ix ,           min.tr_inv.oct_rate ,           min.tr_inv.oct_amt ,           min.tr_inv.oldaradj_ix ,           min.tr_inv.tot_rate ,           min.tr_inv.tot_amt ,           min.tr_inv.freight_rbt_rate ,           min.tr_inv.freight_rbt_amt ,           min.tr_inv.add_st_sc_rate ,           min.tr_inv.add_st_sc_amt ,           min.tr_dely.dely_no  FROM {oj min.tr_inv  LEFT OUTER JOIN min.tr_dely  ON min.tr_inv.dely_ix = min.tr_dely.dely_ix}     WHERE ( min.tr_inv.inv_ix = 5.1700066025e+11 )   

/*** Retrieve - dw_detail    TimeStamp: 29/01/2004 20:08:01:05 ***/
  SELECT  min.tr_inv_item.inv_ix ,           min.tr_inv_item.inv_detl_ix ,           min.tr_inv_item.item_slno ,           min.tr_inv_item.qlty_ix ,           min.tr_inv_item.inchal_detl_ix ,           min.tr_inv_item.inv_item_no_of_bales ,           min.tr_inv_item.inv_item_no_of_reams ,           min.tr_inv_item.inv_item_qnty ,           min.tr_inv_item.inv_item_rate ,           min.tr_inv_item.inv_item_amt ,           min.tr_inv_item.inv_special_discount_rate ,           min.tr_inv_item.inv_special_discount_amt ,           min.tr_inv_item.inv_assessable_value ,           min.tr_inv_item.inv_excise_amt ,           min.tr_inv_item.inv_cess_amt ,           min.tr_inv_item.freight_rbt_amt ,           min.tr_inv_item.add_pack_rate ,           min.tr_inv_item.add_pack_amt ,           min.tr_inchal_st.inchal_memono ,           min.tr_inchal_st.inchal_rrno ,           min.tr_inchal_item_st.lotno ,           min.tr_inv_item.stock_lot_disc_rate ,           min.tr_inv_item.stock_lot_disc_amt     FROM min.tr_inv_item ,           min.tr_inchal_item_st ,           min.tr_inchal_st    

/*** Retrieve - dw_qlty_disp    TimeStamp: 29/01/2004 20:08:47:08 ***/
  SELECT  min.df_qlty.qlty_cd ,           min.df_qlty.qlty_title ,           min.df_qlty.qlty_gsm ,           min.df_qlty.qlty_size1 ,           min.df_qlty.qlty_ream_wt ,           min.df_qlty.qlty_rate_pmt ,           min.df_qlty.qlty_special_discount_pmt ,           min.df_qlty.qlty_excise_rate ,           min.df_qlty.qlty_excise_cess_rate ,           min.df_qlty.qlty_ix ,           min.df_qlty.qlty_excise_tarriff_heading ,           min.df_qlty.qlty_mill_code ,           min.df_qlty.qlty_size2     FROM min.df_qlty      WHERE ( "min"."df_qlty"."qlty_ix" = 0 )   

/*** Retrieve - dw_qlty_disp_2    TimeStamp: 29/01/2004 20:08:49:00 ***/
  SELECT  min.df_qlty.qlty_cd ,           min.df_qlty.qlty_title ,           min.df_qlty.qlty_gsm ,           min.df_qlty.qlty_size1 ,           min.df_qlty.qlty_ream_wt ,           min.df_qlty.qlty_ix ,           min.df_qlty.qlty_size2 ,           min.df_qlty.qlty_rate_pmt ,           min.df_qlty.qlty_special_discount_pmt ,           min.df_qlty.qlty_excise_rate ,           min.df_qlty.qlty_excise_cess_rate ,           min.df_qlty.qlty_excise_tarriff_heading ,           min.df_qlty.qlty_mill_code ,           min.df_qlty.add_pack_rate_pmt     FROM min.df_qlty      WHERE ( "min"."df_qlty"."qlty_ix" = 0 )   

/*** Retrieve - dw_print    TimeStamp: 29/01/2004 20:08:49:49 ***/
  SELECT "min"."df_qlty"."qlty_cd",   
         "min"."df_qlty"."qlty_title",   
         "min"."df_qlty"."qlty_excise_tarriff_heading",   
         "min"."tr_inv_item"."inv_item_no_of_bales",   
         "min"."tr_inv_item"."inv_item_no_of_reams",   
         "min"."df_qlty"."qlty_gsm",   
         "min"."df_qlty"."qlty_size1",   
         "min"."df_qlty"."qlty_size2",   
         "min"."tr_inv"."inv_ix",   
         "min"."df_qlty"."qlty_ream_wt",   
         "min"."tr_inv_item"."inv_item_qnty",   
         "min"."tr_inv_item"."item_slno",   
         "min"."tr_inv_item"."inv_item_rate",   
         "min"."tr_inv_item"."inv_item_amt",   
         "min"."tr_inv_item"."inv_special_discount_rate",   
         "min"."tr_inv_item"."inv_special_discount_amt",   
         "min"."tr_inv_item"."inv_assessable_value",   
         "min"."tr_inv_item"."inv_excise_amt",   
         "min"."tr_inv_item"."inv_cess_amt",   
         "min"."tr_inchal_item_st"."lotno",   
         "min"."tr_inchal_st"."inchal_memono",   
         "min"."tr_inchal_st"."inchal_memodt",   
         "min"."tr_inv"."inv_cd_rate",   
         "min"."tr_inv"."inv_cd_amt",   
         "min"."tr_inv"."inv_inc_rate",   
         "min"."tr_inv"."inv_inc_amt",   
         "min"."tr_inv"."inv_st_rate",   
         "min"."tr_inv"."inv_st_amt",   
         "min"."tr_inv"."inv_cst_rate",   
         "min"."tr_inv"."inv_cst_amt",   
         "min"."tr_inv"."inv_ro_amt",   
         "min"."tr_inv"."inv_nett_amt",   
         "min"."tr_inv"."inv_due_dt",   
         "min"."df_cust"."cust_title",   
         "min"."df_cust"."cust_add1",   
         "min"."df_cust"."cust_cd",   
         "min"."df_cust"."cust_mill_cd",   
         "min"."tr_inv"."inv_no",   
         "min"."tr_inv"."inv_dt",   
         "min"."tr_inv"."oct_rate",   
         "min"."tr_inv"."oct_amt",   
         "min"."tr_dely"."dely_no",   
         "min"."tr_dely"."dely_dt",   
         isnull("min"."tr_inv"."add_st_sc_rate",0) add_st_sc_rate,   
         isnull("min"."tr_inv"."add_st_sc_amt",0)  add_st_sc_amt  
    FROM "min"."df_cust",   
         "min"."df_qlty",   
         "min"."tr_inv",   
         "min"."tr_inv_item",   
         "min"."tr_inchal_item_st",   
         "min"."tr_inchal_st",   
         "min"."tr_dely"  
   WHERE ( "min"."tr_inv_item"."inv_ix" = "min"."tr_inv"."inv_ix" ) and  
         ( "min"."tr_inv_item"."qlty_ix" = "min"."df_qlty"."qlty_ix" ) and  
         ( "min"."tr_inchal_item_st"."inchal_detl_ix" = "min"."tr_inv_item"."inchal_detl_ix" ) and  
         ( "min"."tr_inchal_st"."inchal_ix" = "min"."tr_inchal_item_st"."inchal_ix" ) and  
         ( "min"."df_cust"."cust_ix" = "min"."tr_inv"."cust_ix" ) and  
         ( "min"."tr_dely"."dely_ix" = "min"."tr_inv"."dely_ix" ) and  
         ( ( "min"."tr_inv"."inv_ix" = 5.1700066025e+11 ) )    

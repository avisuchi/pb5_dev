// // Tc Between Tcno And Purch tables
//
//  SELECT min.tr_purch.docno,   
//         min.tr_purch_detl.tc_preffix,   
//         min.tr_purch_detl.tc_fr_no,   
//         min.tr_purch_detl.tc_to_no,   
//         min.df_tcno.tc_preffix,   
//         min.df_tcno.tc_fr_no,   
//         min.df_tcno.tc_to_no,   
//         min.df_tcno.tc_denomination,   
//         min.df_tcno.tc_qnty  
//    FROM min.df_tcno,   
//         min.tr_purch,   
//         min.tr_purch_detl  
//   WHERE ( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
//         ( ( min.tr_purch_detl.tc_preffix = min.df_tcno.tc_preffix ) AND  
//         ( min.tr_purch_detl.tc_fr_no >= min.df_tcno.tc_fr_no ) AND  
//         ( min.tr_purch_detl.tc_fr_no <= min.df_tcno.tc_to_no ) AND  
//         ( min.tr_purch_detl.tc_to_no >= min.df_tcno.tc_fr_no ) AND  
//         ( min.tr_purch_detl.tc_to_no <= min.df_tcno.tc_to_no ) ) 
//;   



// // Tc Between Tcno And sale tables
//
//  SELECT min.tr_sale.docno,   
//         min.tr_sale_detl.tc_preffix,   
//         min.tr_sale_detl.tc_fr_no,   
//         min.tr_sale_detl.tc_to_no,   
//         min.df_tcno.tc_preffix,   
//         min.df_tcno.tc_fr_no,   
//         min.df_tcno.tc_to_no,   
//         min.df_tcno.tc_denomination,   
//         min.df_tcno.tc_qnty  
//    FROM min.df_tcno,   
//         min.tr_sale,   
//         min.tr_sale_detl  
//   WHERE ( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
//         ( ( min.tr_sale_detl.tc_preffix = min.df_tcno.tc_preffix ) AND  
//         ( min.tr_sale_detl.tc_fr_no >= min.df_tcno.tc_fr_no ) AND  
//         ( min.tr_sale_detl.tc_fr_no <= min.df_tcno.tc_to_no ) AND  
//         ( min.tr_sale_detl.tc_to_no >= min.df_tcno.tc_fr_no ) AND  
//         ( min.tr_sale_detl.tc_to_no <= min.df_tcno.tc_to_no ) ) 
//;   
//

  SELECT min.tr_purch.docno,   
         min.tr_purch_detl.tc_preffix,   
         min.tr_purch_detl.tc_fr_no,   
         min.tr_purch_detl.tc_to_no,   
         min.tr_sale.docno,   
         min.tr_sale_detl.tc_preffix,   
         min.tr_sale_detl.tc_fr_no,   
         min.tr_sale_detl.tc_to_no  
    FROM min.df_tcno,   
         min.tr_purch_detl,   
         min.tr_sale_detl,   
         min.tr_purch,   
         min.tr_sale  
   WHERE ( min.tr_sale_detl.purch_detl_ix = min.tr_purch_detl.purch_detl_ix ) and  
         ( min.tr_purch_detl.purch_ix = min.tr_purch.purch_ix ) and  
         ( min.tr_sale_detl.sale_ix = min.tr_sale.sale_ix ) and  
         ( min.tr_purch_detl.tc_preffix = min.df_tcno.tc_preffix ) and  
         ( min.tr_purch_detl.tc_fr_no >= min.df_tcno.tc_fr_no ) and  
         ( min.tr_purch_detl.tc_fr_no <= min.df_tcno.tc_to_no ) and  
         ( min.tr_purch_detl.tc_to_no >= min.df_tcno.tc_fr_no ) and  
         ( min.tr_purch_detl.tc_to_no <= min.df_tcno.tc_to_no ) 
;
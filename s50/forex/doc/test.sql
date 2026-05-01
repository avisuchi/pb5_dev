  SELECT min.df_tcno.bank_ref_dt,   
         min.df_currency.currency_cd,   
         min.df_tcno.tc_denomination,   
         min.df_tcno.tc_preffix,   
         min.df_tcno.tc_fr_no,   
         min.df_tcno.tc_to_no,
			(select list( string(tc_fr_no,' - ',tc_to_no,char(13)+char(10) ) )from min.tr_sale_detl sd
				where sd.tcno_ix = min.df_tcno.tcno_ix)
    FROM min.df_tcno,   
         min.df_currency  
   WHERE ( min.df_currency.currency_ix = min.df_tcno.currency_ix )    

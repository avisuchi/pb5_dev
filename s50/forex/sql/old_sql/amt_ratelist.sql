SELECT	1 as row_type,
   	      min.df_currency.currency_cd ,
				min.tr_purch.docdt,
				'Cash Purchased' title,
         	substr(list( ' '||'('||min.tr_purch_detl.examt||')'||min.tr_purch_detl.exrate_purch),2) amt_rate
	FROM	 	min.df_currency,   
         	min.tr_purch,   
         	min.tr_purch_detl  
	WHERE 	( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
         	( min.tr_purch_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_purch.purch_type in ( 'E','P') ) and
				( min.tr_purch_detl.tc_cn = 'CN')
 	group by min.df_currency.currency_cd,min.tr_purch.docdt,
				title

	union all
	
	SELECT	2 as row_type,
         	min.df_currency.currency_cd ,
				min.tr_sale.docdt,
				'Cash Sold' title,
         	substr(list( ' '||'('||min.tr_sale_detl.examt||')'||min.tr_sale_detl.exrate_sale),2) amt_rate
    FROM 	min.df_currency,   
         	min.tr_sale,   
         	min.tr_sale_detl  
   WHERE 	( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
         	( min.tr_sale_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_sale.sale_type in ( 'S','G') ) and
				( min.tr_sale_detl.tc_cn = 'CN')
 	group by min.df_currency.currency_cd,min.tr_sale.docdt,
				title

	union all

	SELECT	3 as row_type,
         	min.df_currency.currency_cd ,
				min.tr_purch.docdt,
				'TC Purchased' title,
         	substr(list( ' '||'('||min.tr_purch_detl.examt||')'||min.tr_purch_detl.exrate_purch),2) amt_rate
    FROM 	min.df_currency,   
         	min.tr_purch,   
         	min.tr_purch_detl  
   WHERE 	( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
         	( min.tr_purch_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_purch.purch_type in ( 'E','P') ) and
				( min.tr_purch_detl.tc_cn = 'TC')
 	group by min.df_currency.currency_cd,min.tr_purch.docdt,
				title

	union all

	SELECT	4 as row_type,
         	min.df_currency.currency_cd ,
				min.tr_purch.docdt,
				'TC Remitted' title,
         	substr(list( ' '||'('||min.tr_purch_detl.examt||')'||min.tr_purch_detl.exrate_purch),2) amt_rate
    FROM 	min.df_currency,   
         	min.tr_purch,   
         	min.tr_purch_detl  
   WHERE 	( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
         	( min.tr_purch_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_purch.purch_type = 'R' ) and
				( min.tr_purch_detl.tc_cn = 'TC')
 	group by min.df_currency.currency_cd,min.tr_purch.docdt,
				title

	union all

	SELECT	5 as row_type,
         	min.df_currency.currency_cd ,
				min.tr_sale.docdt,
				'TC Sold' title,
         	substr(list( ' '||'('||min.tr_sale_detl.examt||')'||min.tr_sale_detl.exrate_sale),2) amt_rate
    FROM 	min.df_currency,   
         	min.tr_sale,   
         	min.tr_sale_detl  
   WHERE 	( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
         	( min.tr_sale_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_sale.sale_type in ( 'S','G') ) and
				( min.tr_sale_detl.tc_cn = 'TC')
 	group by min.df_currency.currency_cd,min.tr_sale.docdt,
				title

	union all

	SELECT	6 as row_type,
         	min.df_currency.currency_cd ,
				min.tr_sale.docdt,
				'TC Surrendered' title,
         	substr(list( ' '||'('||min.tr_sale_detl.examt||')'||min.tr_sale_detl.exrate_sale),2) amt_rate
    FROM 	min.df_currency,   
         	min.tr_sale,   
         	min.tr_sale_detl  
   WHERE 	( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
         	( min.tr_sale_detl.currency_ix = min.df_currency.currency_ix ) AND  
				( min.tr_sale.sale_type = 'U' ) and
				( min.tr_sale_detl.tc_cn = 'TC')
 	group by min.df_currency.currency_cd,min.tr_sale.docdt,
				title

	order by 1
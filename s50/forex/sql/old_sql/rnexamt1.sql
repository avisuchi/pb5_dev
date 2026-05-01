	select	max(curr_purch.currency_cd) currency,
				sum(curr_purch.amt) curr_amt,
				sum(prv_purch.amt) prv_amt,
				max(curr_purch.doc_type) doc_type,
				curr_purch.tc_cn as tc_cn
	from		{oj
				( SELECT sum(min.tr_purch_detl.examt) amt,   
							min.tr_purch_detl.tc_cn,   
							max(min.df_currency.currency_cd ) currency_cd,
							min.df_currency.currency_ix,
							'PURCHASE' as doc_type,
							min.tr_purch.docdt
					 FROM min.tr_purch,   
							min.tr_purch_detl,   
							min.df_currency  
					WHERE ( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
							( min.tr_purch_detl.currency_ix = min.df_currency.currency_ix ) and   
//							( min.tr_purch.co_ix = isnull(:arg_co_ix,min.tr_purch.co_ix)) and
//							( min.tr_purch_detl.currency_ix = isnull(:arg_currency_ix,min.tr_purch_detl.currency_ix )) and   
							( min.tr_purch.docdt >= isnull(date('1999-10-01'),min.tr_purch.docdt) ) and   
							( min.tr_purch.docdt <= isnull(date('1999-10-31'),min.tr_purch.docdt) )
					group by min.df_currency.currency_ix,
							min.tr_purch.docdt,
							min.tr_purch_detl.tc_cn ) as curr_purch
				left outer join
				( SELECT sum(min.tr_purch_detl.examt) amt,   
							min.tr_purch_detl.tc_cn,   
							max(min.df_currency.currency_cd) currency_cd,
							min.df_currency.currency_ix,
							'PURCHASE' as doc_type,
							min.tr_purch.docdt
					 FROM min.tr_purch,   
							min.tr_purch_detl,   
							min.df_currency  
					WHERE ( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
							( min.tr_purch_detl.currency_ix = min.df_currency.currency_ix ) and   
//							( min.tr_purch.co_ix = isnull(:arg_co_ix,min.tr_purch.co_ix)) and
//							( min.tr_purch_detl.currency_ix = isnull(:arg_currency_ix,min.tr_purch_detl.currency_ix )) and   
							( min.tr_purch.docdt >= isnull(date('1998-10-01'),min.tr_purch.docdt ) )and   
							( min.tr_purch.docdt <= isnull(date('1998-10-31'),min.tr_purch.docdt) )
					group by min.df_currency.currency_ix,
							min.tr_purch.docdt,
							min.tr_purch_detl.tc_cn ) prv_purch
				on curr_purch.currency_ix = prv_purch.currency_ix and
					curr_purch.docdt = prv_purch.docdt and
					curr_purch.tc_cn = prv_purch.tc_cn }
	group by	curr_purch.currency_ix,
				curr_purch.tc_cn
	
	union all

	select	max(curr_sale.currency_cd) currency,
				sum(curr_sale.amt) curr_amt,
				sum(prv_sale.amt) prv_amt,
				max(curr_sale.doc_type) doc_type,
				curr_sale.tc_cn as tc_cn
	from		{oj
				( SELECT sum(min.tr_sale_detl.examt) amt,   
							min.tr_sale_detl.tc_cn,   
							max(min.df_currency.currency_cd) currency_cd,
							min.df_currency.currency_ix,
							'SALE' as doc_type,
							min.tr_sale.docdt
					 FROM min.tr_sale,   
							min.tr_sale_detl,   
							min.df_currency  
					WHERE ( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
							( min.tr_sale_detl.currency_ix = min.df_currency.currency_ix ) and   
//							( min.tr_sale.co_ix = isnull(:arg_co_ix,min.tr_sale.co_ix)) and
//							( min.tr_sale_detl.currency_ix = isnull(:arg_currency_ix,min.tr_sale_detl.currency_ix )) and   
							( min.tr_sale.docdt >= isnull(date('1999-10-01'),min.tr_sale.docdt) )and   
							( min.tr_sale.docdt <= isnull(date('1999-10-31'),min.tr_sale.docdt) )
					group by min.df_currency.currency_ix,
							min.tr_sale.docdt,
							min.tr_sale_detl.tc_cn ) as curr_sale
			left outer join	
			( SELECT sum(min.tr_sale_detl.examt) amt,   
							min.tr_sale_detl.tc_cn,   
							max(min.df_currency.currency_cd) currency_cd,
							min.df_currency.currency_ix,
							'SALE' as doc_type,
							min.tr_sale.docdt
					 FROM min.tr_sale,   
							min.tr_sale_detl,   
							min.df_currency  
					WHERE ( min.tr_sale.sale_ix = min.tr_sale_detl.sale_ix ) and  
							( min.tr_sale_detl.currency_ix = min.df_currency.currency_ix ) and   
//							( min.tr_sale.co_ix = isnull(:arg_co_ix,min.tr_sale.co_ix)) and
//							( min.tr_sale_detl.currency_ix = isnull(:arg_currency_ix,min.tr_sale_detl.currency_ix )) and   
							( min.tr_sale.docdt >= isnull(date('1998-10-01'),min.tr_sale.docdt) )and   
							( min.tr_sale.docdt <= isnull(date('1998-10-31'),min.tr_sale.docdt) )
					group by min.df_currency.currency_ix,
								min.tr_sale.docdt,
								min.tr_sale_detl.tc_cn ) as prv_sale 
		on curr_sale.currency_ix = prv_sale.currency_ix and
			curr_sale.docdt = prv_sale.docdt and
			curr_sale.tc_cn = prv_sale.tc_cn }
	group by curr_sale.currency_ix,
				curr_sale.tc_cn


	order by 1,2
;
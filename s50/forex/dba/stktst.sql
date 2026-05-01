 SELECT									"min"."tr_purch_detl"."currency_ix",
										 sum("min"."tr_purch_detl"."examt" ),
												0,
												0,
												0		
										 FROM "min"."tr_purch_detl", 
												"min"."tr_purch"
										WHERE ( "min"."tr_purch"."purch_ix" = "min"."tr_purch_detl"."purch_ix" ) and
												( "min"."tr_purch_detl"."tc_cn" = 'CN') and
												( "min"."tr_purch"."docdt" <= '2004-03-31' )
								group by  	"min"."tr_purch_detl"."currency_ix"
				

union all 
SELECT						"min"."tr_sale_detl"."currency_ix",
								0,
								sum("min"."tr_sale_detl"."examt" ),
								0,
								0			
										 FROM "min"."tr_sale_detl", 
												"min"."tr_sale"
										WHERE ( "min"."tr_sale"."sale_ix" = "min"."tr_sale_detl"."sale_ix" ) and
												( "min"."tr_sale"."sale_type" <> 'T') and	
												( "min"."tr_sale_detl"."tc_cn" = 'CN') and
												( "min"."tr_sale"."docdt" <= '2004-03-31' )
								group by  	"min"."tr_sale_detl"."currency_ix"
							
union all 
SELECT						"min"."ti_cn_value"."currency_ix",
								0,
								0,
							sum("min"."ti_cn_value"."examt"),
								0
								 FROM "min"."ti_cn_value", 	
										"min"."tr_purch_detl"	
							WHERE ( "min"."tr_purch_detl"."purch_detl_ix" = "min"."ti_cn_value"."purch_detl_ix" ) and
											( "min"."ti_cn_value"."purch_dt" <= '2004-03-31' )
								group by  	"min"."ti_cn_value"."currency_ix"
				
union all 
SELECT						"min"."ti_cn_value"."currency_ix",
								0,
								0,
								0,
								sum("min"."ti_cn_value"."examt")
								 FROM "min"."ti_cn_value", 	
										"min"."tr_sale_detl"	
							WHERE ( "min"."tr_sale_detl"."sale_detl_ix" = "min"."ti_cn_value"."sale_detl_ix" ) and
											( "min"."ti_cn_value"."sale_dt" <= '2004-03-31' )
								group by  	"min"."ti_cn_value"."currency_ix"
				
order by 1 ;
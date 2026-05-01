//alter table min.tr_sale
//add foreign key sale_ag (agent_ix) REFERENCES min.df_ac(ac_ix);

//alter table min.tr_sale
//add foreign key sale_cust (cust_ix) REFERENCES min.df_ac(ac_ix);

//alter table min.tr_purch
//add foreign key purch_ag (agent_ix) REFERENCES min.df_ac(ac_ix);
//
//alter table min.tr_purch
//add foreign key purch_cust (cust_ix) REFERENCES min.df_ac(ac_ix);

//alter table min.tr_sale
//add foreign key sale_co (co_ix) REFERENCES min.df_co(co_ix);
//
//alter table min.tr_purch
//add foreign key purch_co (co_ix) REFERENCES min.df_co(co_ix);

//alter table min.tr_sale_detl
//add foreign key saldetl (sale_ix) REFERENCES min.tr_sale(sale_ix);
//
//alter table min.tr_sale_detl
//add foreign key saldetl_curry (currency_ix) REFERENCES min.df_currency(currency_ix);

//alter table min.tr_purch_detl
//add foreign key purchdetl (purch_ix) REFERENCES min.tr_purch(purch_ix);
//
//alter table min.tr_purch_detl
//add foreign key purchdetl_curry (currency_ix) REFERENCES min.df_currency(currency_ix);


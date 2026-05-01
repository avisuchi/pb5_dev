////=========== Fkey For F.A. Tables ===========
//
//alter table min.df_ac			
//    add foreign key fk1_co_ix (co_ix)
//		references min.df_co (co_ix);
//
//alter table min.df_ac		
//    add foreign key fk1_acslgr_ix (acsl_gr_ix)
//       references min.df_acsl_gr (acsl_gr_ix);
//
//alter table min.df_pb		
//    add foreign key fk1_ac_ix (ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_fa_post		
//    add foreign key fk2_ac_ix (ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_fa_post		
//    add foreign key fk1_pb_ix (pb_ix)
//       references min.df_pb (pb_ix);
//
//alter table min.tr_fa		
//    add foreign key fk2_co_ix (co_ix)
//       references min.df_co (co_ix);
//
//alter table min.tr_fa		
//    add foreign key fk2_pb_ix (pb_ix)
//       references min.df_pb (pb_ix);
//
//alter table min.tr_fa_detl		
//    add foreign key fk1_fa_ix (fa_ix)
//       references min.tr_fa (fa_ix);
//
//alter table min.tr_fa_detl		
//    add foreign key fk3_ac_ix (ac_ix)
//       references min.df_ac (ac_ix);
//

//=========== Fkey For Forex Tables ===========

alter table min.df_currency		
    add foreign key fk1_currency_ix (cn_sale_ac_ix)
       references min.df_ac (ac_ix);

alter table min.df_currency		
    add foreign key fk2_currency_ix (tc_sale_ac_ix)
       references min.df_ac (ac_ix);

alter table min.df_currency		
    add foreign key fk3_currency_ix (cn_purch_ac_ix )
       references min.df_ac (ac_ix);

alter table min.df_currency		
    add foreign key fk4_currency_ix (tc_purch_ac_ix)
       references min.df_ac (ac_ix);

alter table min.df_currency		
    add foreign key fk5_currency_ix (cn_stmt_ac_ix)
       references min.df_ac (ac_ix);

alter table min.df_currency		
    add foreign key fk6_currency_ix (tc_stmt_ac_ix)
       references min.df_ac (ac_ix);

alter table min.df_currency_exrate		
    add foreign key fk1_currency_ix (currency_ix)
       references min.df_currency (currency_ix);

alter table min.tr_sale			
    add foreign key fk3_co_ix (co_ix)
       references min.df_co (co_ix);

alter table min.tr_sale			
    add foreign key fk1_agent_ix (agent_ix)
       references min.df_ac (ac_ix);

alter table min.tr_sale			
    add foreign key fk1_cust_ix (cust_ix)
       references min.df_ac (ac_ix);

alter table min.tr_sale_detl				
    add foreign key fk1_sale_ix (sale_ix)
       references min.tr_sale (sale_ix);

alter table min.tr_sale_detl				
    add foreign key fk1_currency_ix (currency_ix)
       references min.df_currency (currency_ix);

alter table min.tr_remit				
    add foreign key fk4_co_ix (co_ix)
       references min.df_co (co_ix);

alter table min.tr_remit				
    add foreign key fk1_banker_ix (banker_ix)
       references min.df_ac (ac_ix);

alter table min.tr_remit_detl					
    add foreign key fk1_remit_ix (remit_ix)
       references min.tr_remit (remit_ix);

alter table min.tr_remit_detl				
    add foreign key fk1_sale_detl_ix (sale_detl_ix)
       references min.tr_sale_detl (sale_detl_ix);

alter table min.tr_remit_detl				
    add foreign key fk2_currency_ix (currency_ix)
       references min.df_currency (currency_ix);

alter table min.tr_purch				
    add foreign key fk5_co_ix (co_ix)
       references min.df_co (co_ix);

alter table min.tr_purch				
    add foreign key fk2_agent_ix (agent_ix)
       references min.df_ac (ac_ix);

alter table min.tr_purch				
    add foreign key fk2_cust_ix (cust_ix)
       references min.df_ac (ac_ix);

alter table min.tr_purch_detl					
    add foreign key fk1_purch_ix (purch_ix)
       references min.tr_purch (purch_ix);

alter table min.tr_purch_detl				
    add foreign key fk3_currency_ix (currency_ix)
       references min.df_currency (currency_ix);

alter table min.tr_surdr				
    add foreign key fk6_co_ix (co_ix)
       references min.df_co (co_ix);

alter table min.tr_surdr				
    add foreign key fk1_dealer_ix (dealer_ix)
       references min.df_ac (ac_ix);

alter table min.tr_surdr_detl					
    add foreign key fk1_surdr_ix (surdr_ix)
       references min.tr_surdr (surdr_ix);

alter table min.tr_surdr_detl				
    add foreign key fk1_purch_detl_ix (purch_detl_ix)
       references min.tr_purch_detl (purch_detl_ix);

alter table min.tr_surdr_detl				
    add foreign key fk4_currency_ix (currency_ix)
       references min.df_currency (currency_ix);

alter table min.tr_sale			
    add foreign key fk1_sale_ix (sale_exe_ix)
		references min.df_sale_exe (sale_exe_ix);

   alter table min.tr_sale			
    add foreign key fk_12 (acyear_ix)
	 references min.df_acyear (acyear_ix);

CREATE UNIQUE INDEX "tr_sale UNIQUE (docno,acyear_ix)"
        ON "min"."tr_sale"
        ("docno" ,
       "acyear_ix" );

  alter table min.tr_purch
    add foreign key fk_12 (acyear_ix)
	 references min.df_acyear (acyear_ix);
 
   alter table min.tr_purch add unique (docno,acyear_ix);




//alter table min.df_currency_exrate
//add( exrate_unit	numeric(7,2) ) ; 
//

//alter table min.df_co
//add( licence_no			varchar(50) ) ; 

//alter table min.df_currency
//add( 	cn_sale_ac_ix	numeric(18,0),
//		tc_sale_ac_ix	numeric(18,0),
//		cn_purch_ac_ix	numeric(18,0),
//		tc_purch_ac_ix	numeric(18,0),
//		cn_stmt_ac_ix	numeric(18,0),
//		tc_stmt_ac_ix	numeric(18,0) ) ; 


//alter table min.tr_sale_detl
//add( quota	varchar(5) ) ; 
//
//alter table min.df_currency		
//    add foreign key fk1_currency_ix (cn_sale_ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_currency		
//    add foreign key fk2_currency_ix (tc_sale_ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_currency		
//    add foreign key fk3_currency_ix (cn_purch_ac_ix )
//       references min.df_ac (ac_ix);
//
//alter table min.df_currency		
//    add foreign key fk4_currency_ix (tc_purch_ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_currency		
//    add foreign key fk5_currency_ix (cn_stmt_ac_ix)
//       references min.df_ac (ac_ix);
//
//alter table min.df_currency		
//    add foreign key fk6_currency_ix (tc_stmt_ac_ix)
//       references min.df_ac (ac_ix);
//
//
//alter table min.tr_purch
//add( 	fa_ix		numeric(18,0),
//		pb_ix		numeric(18,0),
//		adj_ix	numeric(18,0)) ; 
//
//alter table min.tr_sale
//add( 	fa_ix		numeric(18,0),
//		pb_ix		numeric(18,0),
//		adj_ix	numeric(18,0)) ;
//
//alter table min.tr_remit
//add( 	fa_ix		numeric(18,0),
//		pb_ix		numeric(18,0),
//		adj_ix	numeric(18,0)) ; 
//
//alter table min.tr_surdr
//add( 	fa_ix		numeric(18,0),
//		pb_ix		numeric(18,0),
//		adj_ix	numeric(18,0)) ; 
//
//alter table min.tr_purch
//add( chq_details			varchar(200)) ; 
											
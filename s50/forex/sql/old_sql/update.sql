//alter table min.tr_sale
//add ( spons_org			varchar(100));
//alter table min.tr_sale
//add ( acyear_ix			numeric(18,0) ,
//      chq_no         varchar(20),   
//        docno_g          varchar(20));
//          
//    alter table min.tr_sale			
//    add foreign key fk_12 (acyear_ix)
//	 references min.df_acyear (acyear_ix);

//alter table min.tr_sale add unique (docno,acyear_ix); 
//
//alter table min.tr_purch
//add ( docno_p			varchar(20),
//      docno_e			varchar(20),
//      chq_no         varchar(20),
//      acyear_ix	   numeric(18,0)  
//);
//     alter table min.tr_purch
//    add foreign key fk_12 (acyear_ix)
//	 references min.df_acyear (acyear_ix);
 
   alter table min.tr_purch add unique (docno,acyear_ix);

//
//
//drop table min.tmp_daily_summ
//;
//create table min.tmp_daily_summ
//( 	session_id					numeric(18,0),
//	curry_ix						numeric(18,0),
//	purch_open_bal				numeric(15,2),
//	sale_open_bal				numeric(15,2),
//	curry_purch_pub			numeric(15,2),
//	curry_purch_ad				numeric(15,2),
//	curry_purch_ffmc			numeric(15,2),
//	curry_purch_rmc			numeric(15,2),
//	curry_purch_abroad		numeric(15,2),
//	curry_sale_pub				numeric(15,2),
//	curry_sale_ad				numeric(15,2),
//	curry_sale_ffmc			numeric(15,2),
//	curry_sale_abroad			numeric(15,2),
//);

////drop table min.tmp_month_summ
////;
////
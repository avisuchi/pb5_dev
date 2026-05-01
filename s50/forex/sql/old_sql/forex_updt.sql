//drop table min.df_tcno
//;
//create table min.df_tcno
//(
//   min_uid           varchar(50) not null default current user		,
//   min_mid           varchar(50)                   					,
//   min_stat          varchar(50)                   					,
//	currency_ix			numeric(18,0)											,
//	tcno_ix				numeric(18,0)											,
//	tc_preffix			varchar(10)												,
//	tc_fr_no				varchar(20)												,
//	tc_to_no				varchar(20)												,
//	tc_denomination	numeric(7,2)											,
//	tc_qnty				numeric(7,2)											,
//	bank_ref_no			varchar(50)												,
//	bank_ref_dt			date														,
//	notes					varchar(500)											,
//	primary key (tcno_ix)														,
//	foreign key fk_tcno_curry_ix (currency_ix) references min.df_currency (currency_ix)
//)
//;
//
//CREATE  INDEX "tc_from_no_tcno"
//        ON "min"."df_tcno"
//        ("tc_preffix" ,
//       "tc_fr_no" );
// 
//CREATE  INDEX "tc_to_no_tcno"
//        ON "min"."df_tcno"
//        ("tc_preffix" ,
//       "tc_to_no" );
//
//
//
//drop table	min.tr_currency_exrate
//;
//create table	min.tr_currency_exrate
//(	
//	min_uid				varchar(50) 	not null	default current user	,
//	min_mid				varchar(50) 											,
//  	min_stat				varchar(50)  											,
//	exrt_ix				numeric(18,0)	not null								,
//	exrate_ix			numeric(18,0)	not null								,
//	currency_ix			numeric(18,0)	not null								,
//	tc_cn					varchar(3)												,
//	exrate_dt			datetime														,
//	exrate_sale			numeric(8,3)											,
//	exrate_purch		numeric(8,3)											,
//	exrate_remit		numeric(8,3)											,
//	exrate_unit			numeric(7,2)											,
//	notes            	varchar(500)                  					,
//	primary key	(exrt_ix)														,
//	foreign key (exrate_ix) references min.df_currency_exrate(exrate_ix)		
//);
//	
//CREATE  INDEX "tc_from_no_purc"
//        ON "min"."tr_purch_detl"
//        ("tc_cn" ,
//       "tc_preffix" );
// 
//CREATE  INDEX "tr_to_no_purc"
//        ON "min"."tr_purch_detl"
//        ("tc_preffix" ,
//       "tc_to_no" );
// 
//CREATE  INDEX "tc_from_no_sale"
//        ON "min"."tr_sale_detl"
//        ("tc_preffix" ,
//       "tc_fr_no" );
// 
//CREATE  INDEX "tc_to_no_sale"
//        ON "min"."tr_sale_detl"
//        ("tc_preffix" ,
//       "tc_to_no" );


//alter table min.tr_purch
//add ( purch_exe_ix		numeric(18,0));

//alter table min.tr_purch
//add foreign key fk2_pslexe_ix (purch_exe_ix)
//		references min.df_sale_exe (sale_exe_ix);

//alter table min.tr_purch_detl
//add( sale_detl_ix numeric(18,0));
//
//alter table min.tr_sale_detl
//add( purch_detl_ix numeric(18,0));
//
//alter table min.tr_purch_detl
//add foreign key fk1_pd_sd_ix (sale_detl_ix)
//		references min.tr_sale_detl (sale_detl_ix);
//
//alter table min.tr_sale_detl
//add foreign key fk1_sd_pd_ix (purch_detl_ix)
//		references min.tr_purch_detl (purch_detl_ix);

alter table min.tr_sale_detl
add( tcno_ix numeric(18,0));

alter table min.tr_purch_detl
add foreign key fk1_sd_tcno_ix (tcno_ix)
		references min.df_tcno (tcno_ix);




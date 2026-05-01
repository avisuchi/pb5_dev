drop table min.tr_surdr_detl ;

drop table min.tr_surdr ;

drop table min.tr_purch_detl ;

drop table min.tr_purch ;

drop table min.tr_remit_detl ;

drop table min.tr_remit ;

drop table min.tr_sale_detl ;

drop table min.tr_sale ;

drop table min.df_currency_exrate ;

drop table min.df_currency ;

drop table min.df_ac ;


//============ F. A. tables ============

//create table tmp_cash_flow
//(
//    session_id          numeric(18)           not null,
//    co_ix               numeric(18)           not null,
//    fa_ix               numeric(18)           not null,
//    pb_ix               numeric(18)           not null,
//    fa_date             date                          ,
//    ac_ix               numeric(18)           not null,
//    drcr                char(1)                       ,
//    amt                 numeric(18,2)                 
//);
//
//create table menu
//(
//    menu_ix             numeric(18)           not null,
//    parent_menu_ix      numeric(18)                   ,
//    item                varchar(50)                   ,
//    description         varchar(50)                   ,
//    window              varchar(50)                   ,
//    parm                varchar(50)                   ,
//    appl_id             varchar(50)                   ,
//    primary key (menu_ix)
//);
//
//
//create table df_co
//(
//    min_uid             varchar(50)           not null
//        default current user,
//    min_mid             varchar(50)                   ,
//    min_stat            varchar(50)                   ,
//    co_ix               numeric(18)           not null,
//    co_cd               varchar(15)                   ,
//    co_title            varchar(50)           not null,
//    address             varchar(200)                  ,
//    notes               varchar(500)                  ,
//    itax                varchar(50)                   ,
//    stax                varchar(200)                  ,
//    primary key (co_ix)
//);
//
//create unique index co_cd on df_co (co_cd asc);
//
//create unique index co_title on df_co (co_title asc);
//
//
//create table df_acsl_gr
//(
//    min_uid             varchar(50)           not null
//        default current user,
//    min_mid             varchar(50)                   ,
//    min_stat            varchar(50)                   ,
//    acsl_gr_ix          numeric(18)           not null,
//    acsl_gr_cd          varchar(15)                   ,
//    acsl_gr_title       varchar(50)           not null,
//    acsl_gr_type        char(10)                      ,
//    print_pos           numeric(8,4)                  ,
//    notes               varchar(500)                  ,
//    primary key (acsl_gr_ix)
//);
//
//create unique index acsl_gr_cd on df_acsl_gr (acsl_gr_cd asc);
//
//create unique index acsl_gr_title on df_acsl_gr (acsl_gr_title asc);
//
//
//create table df_cost
//(
//    min_uid             varchar(50)           not null
//        default current user,
//    min_mid             varchar(50)                   ,
//    min_stat            varchar(50)                   ,
//    cost_ix             numeric(18)           not null,
//    cost_cd             varchar(15)                   ,
//    cost_title          varchar(50)           not null,
//    cost_type           varchar(10)                   ,
//    notes               varchar(500)                  ,
//    primary key (cost_ix)
//);
//
//create unique index cost_cd on df_cost (cost_cd asc);
//
//create unique index cost_title on df_cost (cost_title asc);


create table min.df_ac
(
	min_uid				varchar(50)		not null	default current user	,
   min_mid    	      varchar(50)    					               ,
   min_stat    	   varchar(50)												,
   ac_ix          	numeric(18)		not null								,
   ac_cd            	varchar(15)         									,
   ac_title         	varchar(50)		not null								,
   address          	varchar(200)   										,
   phone            	varchar(50)                   					,
   fax              	varchar(50)                   					,
   itax             	varchar(50)                   					,
   stax             	varchar(200)                  					,
   ac_type          	char(10)                      					,
   acsl_gr_ix       	numeric(18)                   					,
   co_ix            	numeric(18)                   					,
   print_pos        	numeric(8,4)                  					,
   notes            	varchar(500)                  					,
	licence_no			varchar(50)												,
	agt_cr_limit_amt  numeric(12,2)											,
  	agt_cr_limit_day	numeric(5)												,
  	agt_comm_rt_cn		numeric(7,2)											,
  	agt_comm_rt_tc		numeric(7,2)											,	
	cust_comm_rt		numeric(7,2)											,
   primary key (ac_ix)
);

create unique index ac_cd on min.df_ac (ac_cd asc);

create unique index ac_title on min.df_ac (ac_title asc);


//create table df_pb
//(
//    min_uid             varchar(50)           not null
//        default current user,
//    min_mid             varchar(50)                   ,
//    min_stat            varchar(50)                   ,
//    pb_ix               numeric(18)           not null,
//    pb_cd               varchar(15)                   ,
//    pb_title            varchar(50)           not null,
//    pb_type             varchar(10)                   ,
//    ac_ix               numeric(18)                   ,
//    dir_entry           varchar(3)                    ,
//    notes               varchar(500)                  ,
//    primary key (pb_ix)
//);
//
//create unique index pb_cd on df_pb (pb_cd asc);
//
//create unique index pb_title on df_pb (pb_title asc);
//
//
//create table df_fa_post
//(
//    fapost_ix           numeric(18)           not null,
//    module_id           varchar(50)           not null,
//    post_id             varchar(50)           not null,
//    pb_ix               numeric(18)                   ,
//    ac_ix               numeric(18)                   ,
//    print_summary       varchar(50)                   ,
//    primary key (fapost_ix)
//);
//
//create unique index "df_fa_post unique (module_id,p" on df_fa_post (module_id asc, post_id asc);
//
//create table df_acyear
//(
//    acyear_ix           numeric(18)           not null,
//    short_yr            varchar(50)           not null,
//    long_yr             varchar(50)                   ,
//    from_dt             date                          ,
//    to_dt               date                          ,
//    primary key (acyear_ix)
//);
//
//create unique index "df_acyear unique (short_yr)" on df_acyear (short_yr asc);
//
//
//create table tr_fa
//(
//    min_uid             varchar(50)           not null
//        default current user,
//    min_mid             varchar(50)                   ,
//    min_stat            varchar(50)                   ,
//    fa_ix               numeric(18)           not null,
//    co_ix               numeric(18)           not null,
//    pb_ix               numeric(18)           not null,
//    ref_no              varchar(15)                   ,
//    fa_date             date                  not null,
//    narration           varchar(2000)                 ,
//    notes               varchar(500)                  ,
//    acyear_ix           numeric(18)                   ,
//    primary key (fa_ix)
//);
//
//
//create table tr_fa_detl
//(
//    fa_ix               numeric(18)           not null,
//    fa_detl_ix          numeric(18)           not null,
//    ac_ix               numeric(18)           not null,
//    drcr                char(1)               not null,
//    amt                 numeric(15,2)         not null,
//    narration           varchar(2000)                 ,
//    notes               varchar(500)                  ,
//    cq_no               varchar(20)                   ,
//    cq_clg_dt           date                          ,
//    cost_ix             numeric(18)                   ,
//    adj_id              numeric(18)                   ,
//    orig_adj_id         numeric(18)                   ,
//    print_summary       varchar(10)                   ,
//    slno                numeric(5)                    ,
//    primary key (fa_detl_ix)
//);


//============ Forex tables ============

create table	min.df_currency
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	currency_ix			numeric(18,0)	not null								,
	currency_cd			varchar(20)												,
	currency_title		varchar(50)												,
	currency_country	varchar(50)												,
	tc_exists			varchar(3)												,
	notes            	varchar(500)                  					,
	primary key		(currency_ix)	
);

create unique index currency_cd on min.df_currency (currency_cd asc);

create unique index currency_title on min.df_currency (currency_title asc);


create table	min.df_currency_exrate
(	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	exrate_ix			numeric(18,0)	not null								,
	currency_ix			numeric(18,0)	not null								,
	tc_cn					varchar(3)												,
	exrate_dt			date														,
	exrate_sale			numeric(8,3)											,
	exrate_purch		numeric(8,3)											,
	exrate_remit		numeric(8,3)											,
	exrate_unit			numeric(7,2)											,
	notes            	varchar(500)                  					,
	primary key	(exrate_ix)		
);


CREATE TABLE "min"."tr_sale"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "sale_ix" numeric(20,0) NOT NULL ,
                     "co_ix" numeric(20,0)  ,
                     "sale_type" varchar(20)  ,
                     "docno" varchar(20) NOT NULL ,
                     "docdt" date  ,
                     "agent_ix" numeric(20,0)  ,
                     "cust_ix" numeric(20,0)  ,
                     "cust_name" varchar(50)  ,
                     "cust_address" varchar(200)  ,
                     "cust_nationality" varchar(50)  ,
                     "cust_destination" varchar(100)  ,
                     "cust_tkt_no" varchar(50)  ,
                     "cust_journey_dt" date  ,
                     "cust_stay_prd" varchar(20)  ,
                     "docno_b" varchar(20)  ,
                     "pass_no" varchar(20)  ,
                     "pass_issu_dt" date  ,
                     "pass_issu_place" varchar(50)  ,
                     "pass_valid_upto" date  ,
                     "tot_examt_value" numeric(17,2)  ,
                     "ag_tot_comm_amt" numeric(17,2)  ,
                     "tot_amt" numeric(17,2)  ,
                     "cust_tot_comm_amt" numeric(17,2)  ,
                     "chq_details" varchar(200)  ,
                     "sale_exe_ix" numeric(20,0)  ,
                     "notes" varchar(500)  ,
                     "fa_ix" numeric(20,0)  ,
                     "pb_ix" numeric(20,0)  ,
                     "adj_ix" numeric(20,0)  ,
                     "spons_org" varchar(100)  ,
                     "acyear_ix" numeric(20,0) NOT NULL ,
                     "docno_g" varchar(20)  ,
                     "chq_no" varchar(20),
                   PRIMARY KEY ("sale_ix")
 );

create table min.tr_sale_detl	
(	
	sale_detl_ix		numeric(18,0)	not null								,
	sale_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_sale			numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(sale_detl_ix)				
);



create table min.tr_remit	
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	remit_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	banker_ix			numeric(18,0)											,
	tot_examt_value	numeric(15,2)											,
	othr_amt				numeric(10,2)											,
	tot_amt				numeric(15,2)											,
	chq_detials			varchar(200)											,				
	notes            	varchar(500)                  					,
	primary key	(remit_ix)	
);


create table min.tr_remit_detl	
( 	
	remit_detl_ix		numeric(18,0)	not null								,
	remit_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	sale_detl_ix		numeric(18,0)											,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_remit		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(remit_detl_ix)	
);



CREATE TABLE "min"."tr_purch"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "purch_ix" numeric(20,0) NOT NULL ,
              "co_ix" numeric(20,0)  ,
              "purch_type" varchar(20)  ,
              "docno" varchar(20)  not null,
              "docdt" date  ,
              "agent_ix" numeric(20,0)  ,
              "cust_ix" numeric(20,0)  ,
              "cust_name" varchar(50)  ,
              "cust_address" varchar(200)  ,
              "cust_nationality" varchar(50)  ,
              "pass_no" varchar(20)  ,
              "pass_issu_dt" date  ,
              "pass_issu_place" varchar(50)  ,
              "pass_valid_upto" date  ,
              "ag_tot_comm_amt" numeric(17,2)  ,
              "cust_tot_comm_amt" numeric(17,2)  ,
              "tot_examt_value" numeric(17,2)  ,
              "tot_amt" numeric(17,2)  ,
              "notes" varchar(500)  ,
              "fa_ix" numeric(20,0)  ,
              "pb_ix" numeric(20,0)  ,
              "adj_ix" numeric(20,0)  ,
              "chq_details" varchar(200),
              "docno_p"		varchar(20),
              "docno_e"		varchar(20),
              "chq_no"     varchar(20),
              "acyear_ix"  numeric(18,0) not null, 
             PRIMARY KEY ("purch_ix"));

create table min.tr_purch_detl	
(	
	purch_detl_ix		numeric(18,0)	not null								,
	purch_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_purch		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(purch_detl_ix)				
);


create table min.tr_surdr	
( 	
	min_uid				varchar(50) 	not null	default current user	,
	min_mid				varchar(50) 											,
  	min_stat				varchar(50)  											,
	surdr_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	dealer_ix			numeric(18,0)											,
	tot_examt_value	numeric(15,2)											,
	othr_amt				numeric(10,2)											,
	tot_amt				numeric(15,2)											,
	chq_detials			varchar(200)											,				
	notes            	varchar(500)                  					,
	primary key	(surdr_ix)	
);


create table min.tr_surdr_detl	
( 	
	surdr_detl_ix		numeric(18,0)	not null								,
	surdr_ix				numeric(18,0)	not null 							,
	slno					numeric(5,0)	not null								,
	purch_detl_ix		numeric(18,0)											,
	currency_ix			numeric(18,0)											,
	tc_cn					varchar(3)												,
	tc_preffix			varchar(10)												,
	tc_fr_no				varchar(20)												,
	tc_to_no				varchar(20)												,
	tc_denomination	numeric(7,2)											,
	tc_qnty				numeric(7,2)											,
	examt					numeric(15,2)											,
	exrate_surdr		numeric(8,3)											,
	examt_value			numeric(15,2)											,
	primary key	(surdr_detl_ix)	
);

CREATE TABLE "min"."df_ac_list"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ac_list_ix" numeric(18,0) NOT NULL ,
              "list_name" varchar(50) NOT NULL ,
              "ac_ix" numeric(18,0) NOT NULL ,
              "notes" varchar(500)
       , PRIMARY KEY ("ac_list_ix"));
 
CREATE UNIQUE INDEX "list_ac"
        ON "min"."df_ac_list"
        ("list_name" ,
       "ac_ix" );
 
create table min.df_acyear
(
	acyear_ix		numeric(18,0),
	short_yr			varchar(50),
	long_yr			varchar(50),
	from_dt			date,
	to_dt				date,
	primary key	(acyear_ix)
)
;	

alter table min.df_ac add ( from_dt			datetime );

//alter table "min"."df_cost" add(
//              "notes" varchar(500));
//
//CREATE UNIQUE INDEX "df_cost unique (cost_cd)"
//        ON "min"."df_cost"
//        ("cost_cd" );
// 
//CREATE UNIQUE INDEX "df_cost unique (cost_title)"
//        ON "min"."df_cost"
//        ("cost_title" );
//

//CREATE TABLE "min"."df_acsl_gr"
//               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
//              "min_mid" varchar(50)  ,
//              "min_stat" varchar(50)  ,
//              "acsl_gr_ix" numeric(18,0) NOT NULL ,
//              "acsl_gr_cd" varchar(15)  ,
//              "acsl_gr_title" varchar(50) NOT NULL ,
//              "acsl_gr_type" char(10)  ,
//              "print_pos" numeric(8,4)  ,
//              "notes" varchar(500)
//       , PRIMARY KEY ("acsl_gr_ix"));
// 
//CREATE UNIQUE INDEX "acsl_gr_cd"
//        ON "min"."df_acsl_gr"
//        ("acsl_gr_cd" );
// 
//CREATE UNIQUE INDEX "acsl_gr_title"
//        ON "min"."df_acsl_gr"
//        ("acsl_gr_title" );
//
// grant all on "min"."df_acsl_gr" to min_user
//;
//
//create table min.tmp_cash_flow
//				(	session_id numeric(18,0) not null,
//					co_ix numeric(18,0) not null,
//					fa_ix numeric(18,0) not null,
//					pb_ix numeric(18,0) not null,
//					fa_date date,
//					ac_ix numeric(18,0) not null,
//					drcr char(1),
//					amt numeric(18,2) ) ;
//
//grant all on min.tmp_cash_flow to min_user ;

//update	min.df_ac
//set		ac_type = 'L'
//where    ac_type is null ;
//
//commit ;
//




//drop table "min"."tr_fa_detl" ;
//
//
//CREATE TABLE "min"."tr_fa_detl"
//                      ("fa_ix" numeric(18,0) NOT NULL ,
//                     "fa_detl_ix" numeric(18,0) NOT NULL ,
//                     "ac_ix" numeric(18,0) NOT NULL ,
//                     "drcr" char(1) NOT NULL ,
//                     "amt" numeric(15,2) NOT NULL ,
//                     "narration" varchar(2000)  ,
//                     "notes" varchar(500)  ,
//                     "cq_no" varchar(20)  ,
//                     "cq_clg_dt" date  ,
//                     "adj_id" numeric(18,0)  ,
//                     "orig_adj_id" numeric(18,0)  ,
//                     "print_summary" varchar(10)  ,
//                     "slno" numeric(18,0)  ,
//                     "cost_ix" numeric(18,0)  ,
//                     "item_ix" numeric(18,0)  ,
//                     "qnty" numeric(18,4)
//              , PRIMARY KEY ("fa_detl_ix")
//       , FOREIGN KEY "account_head_ix" ("ac_ix"
//       ) REFERENCES "min"."df_ac"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "cost_fk" ("cost_ix"
//       ) REFERENCES "min"."df_cost"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "item_fk" ("item_ix"
//       ) REFERENCES "min"."df_item"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "fa_master_ix" ("fa_ix"
//       ) REFERENCES "min"."tr_fa"
//       ON DELETE  RESTRICT
//       );
//
//grant all on min.tr_py_adv to min_user ;
//
//alter table min.df_co add(itax varchar (50),
//                      stax varchar (50));
//
//drop table min.ti_py_paysum ;
//
//drop table min.ti_py_paysum_co ;
//
//CREATE TABLE "min"."ti_py_paysum"
//                      ("min_uid" varchar(50)  DEFAULT current user,
//                     "min_mid" varchar(50)  ,
//                     "min_stat" varchar(50)  ,
//                     "paysum_ix" numeric(18,0) NOT NULL ,
//                     "prd_ix" numeric(18,0) NOT NULL ,
//                     "codept_ix" numeric(18,0) NOT NULL ,
//                     "epf_adm_chrg_ba" numeric(12,2) NOT NULL ,
//                     "epf_adm_chrg_rate" numeric(12,2) NOT NULL ,
//                     "epf_adm_chrg_amt" numeric(12,2) NOT NULL ,
//                     "edli_ba" numeric(12,2) NOT NULL ,
//                     "edli_rate" numeric(12,2) NOT NULL ,
//                     "edli_rate_amt" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_ba" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_amt" numeric(12,2) NOT NULL ,
//                     "co_ix" numeric(18,0)  ,
//                     "comp_1_amt" numeric(12,2)  ,
//                     "comp_2_amt" numeric(12,2)  ,
//                     "comp_3_amt" numeric(12,2)  ,
//                     "comp_4_amt" numeric(12,2)  ,
//                     "comp_5_amt" numeric(12,2)  ,
//							"comp_6_amt" numeric(12,2)  ,
//                     "comp_7_amt" numeric(12,2)  ,
//                     "comp_8_amt" numeric(12,2)  ,
//                     "comp_9_amt" numeric(12,2)  ,
//                     "othrs_amt" numeric(12,2)  ,
//                     "ptax_amt" numeric(12,2)  ,
//                     "itax_amt" numeric(12,2)  ,
//                     "empe_epf_amt" numeric(12,2)  ,
//                     "empr_epf_amt" numeric(12,2)  ,
//                     "empe_fpf_amt" numeric(12,2)  ,
//                     "empr_fpf_amt" numeric(12,2)  ,
//							"empe_ppf_amt" numeric(12,2)  ,
//                     "empr_ppf_amt" numeric(12,2)  ,
//                     "empe_esi_amt" numeric(12,2)  ,
//                     "empr_esi_amt" numeric(12,2)  ,
//                     "emp_tot_earn" numeric(12,2)  ,
//                     "emp_tot_ded" numeric(12,2)  ,
//                     "emp_tot_pay" numeric(12,2)  ,
//                     "oth_adj" numeric(12,2)  ,
//                     "adv_ded" numeric(12,2)  ,
//                     "emp_net_pay" numeric(12,2)  ,
//                     "emp_lwf_amt" numeric(12,2)  ,
//                     "empr_lwf_amt" numeric(12,2)  ,
//                     "fa_ix" numeric(18,0)
//              , PRIMARY KEY ("paysum_ix")
//       , FOREIGN KEY "ti_py_paysum_f3" ("codept_ix"
//       ) REFERENCES "min"."df_py_codept"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "ti_py_paysum_f1" ("prd_ix"
//       ) REFERENCES "min"."df_py_prd"
//       ON DELETE  RESTRICT
//       );
// 
//
// 
//CREATE TABLE "min"."ti_py_paysum_co"
//                      ("min_uid" varchar(50)  DEFAULT current user,
//                     "min_mid" varchar(50)  ,
//                     "min_stat" varchar(50)  ,
//                     "paysum_co_ix" numeric(18,0) NOT NULL ,
//                     "prd_ix" numeric(18,0) NOT NULL ,
//                     "co_ix" numeric(18,0) NOT NULL ,
//                     "epf_adm_chrg_ba" numeric(12,2) NOT NULL ,
//                     "epf_adm_chrg_rate" numeric(12,2) NOT NULL ,
//                     "epf_adm_chrg_amt" numeric(12,2) NOT NULL ,
//                     "edli_ba" numeric(12,2) NOT NULL ,
//                     "edli_rate" numeric(12,2) NOT NULL ,
//                     "edli_rate_amt" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_ba" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
//                     "edli_adm_chrg_amt" numeric(12,2) NOT NULL
//              , PRIMARY KEY ("paysum_co_ix")
//       , FOREIGN KEY "ti_py_paysum_co_f2" ("co_ix"
//       ) REFERENCES "min"."df_co"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "ti_py_paysum_co_f1" ("prd_ix"
//       ) REFERENCES "min"."df_py_prd"
//       ON DELETE  RESTRICT
//       );
// 

//delete from min.tr_fa_detl
//from	min.tr_fa,
//		min.tr_fa_detl
//where min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix 
//and	min.tr_fa.min_mid = 'd_ti_py_pay_1'
//;
//
//commit ;
//
//delete from min.tr_fa
//where	min.tr_fa.min_mid = 'd_ti_py_pay_1'
//;
//
//commit ;


//select 	fh.fa_ix,
//			max( fh.fa_date ),
//			max( fh.ref_no ),
//			max( fh.min_mid ),
//			sum( fd.amt )
//from 		min.tr_fa fh,
//			min.tr_fa_detl fd
//where		fh.fa_ix = fd.fa_ix
//group by	fh.fa_ix
//having 	sum( fd.amt ) <> 0 
//;

alter table "min"."df_cost" add(
              "cost_type" varchar(50));


create index tr_fa_I1 on min.tr_fa( fa_date );

alter table min.df_acsl_gr add (css_prn_pos	numeric(6,2));

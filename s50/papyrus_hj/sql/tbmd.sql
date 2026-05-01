
////16-jan-2000
//
//ALTER TABLE "min"."tr_inchal_reel_detl" ADD "net_wt" numeric(12,2);
//
//ALTER TABLE "min"."df_machine" ADD "mc_type" varchar(30);
//
//ALTER TABLE "min"."df_qlty_desc" ADD "mill_code" decimal(18,0);
//
//ALTER TABLE "min"."tr_inchal_item_st" add (								
//								"assessable_value" 	numeric(10,2)  ,
//                     	"excise_amt" 		numeric(10,2)  ,
//                     	"cess_amt" 		numeric(10,2));
//
//ALTER TABLE "min"."tr_daily_bdl_detl" ADD "load_key_no" varchar(15),
//       ADD "lotno" varchar(15);
//
//ALTER TABLE "min"."tr_daily_bdl" DELETE "machine_ix";
//
//ALTER TABLE "min"."tr_daily_bdl" ADD "machine_type" varchar(30);
//
//CREATE TABLE "min"."tr_inv_mill_detl"
//                      (
//			"mill_detl_ix" 		numeric(18,0) NOT NULL ,
//			"inv_ix" 				numeric(18,0) NOT NULL ,
//			"mill_chal_no"			varchar(30),
//			"mill_dt"				date,
//			"mill_qnty"		numeric(10,2)
//         , PRIMARY KEY ("mill_detl_ix")       
//       , FOREIGN KEY "inv_ix" ("inv_ix"
//       ) REFERENCES "min"."tr_inv"
//       ON DELETE  RESTRICT
//       );
//grant all on "min"."tr_inv_mill_detl" to min_user;
//
//ALTER TABLE "min"."tr_inv_detl" DELETE "mill_chal_no",
//       DELETE "mill_dt",
//       DELETE "mill_qnty";
//
//ALTER TABLE "min"."tr_inv" ADD "pla_no" varchar(30);
//// modified Cutting Advice 
//
//CREATE TABLE "min"."tr_cutadv"
//                (
//		"min_uid" varchar(50) NOT NULL DEFAULT current user,
//		"min_mid" varchar(15)  ,
//		"min_stat" varchar(15)  ,
//		"cutadv_ix" numeric(18,0) NOT NULL ,
//		"co_ix" numeric(18,0) NOT NULL,
//		"godown_ix" numeric(18,0),
//		"acyear_ix" numeric(18,0),
//		"cutadv_no" varchar(15) NOT NULL ,
//		"cutadv_dt" date NOT NULL ,
//		"machine_ix" numeric(18,0) NOT NULL ,
//		"tot_wt" numeric(13,3) NOT NULL ,
//		"narration" varchar(250),		
//               PRIMARY KEY ("cutadv_ix")
//       , FOREIGN KEY "machine_ix" ("machine_ix")
//        REFERENCES "min"."df_machine"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "co_ix" ("co_ix")
//       	 REFERENCES "min"."df_co"
//       	ON DELETE  RESTRICT
//	, FOREIGN KEY "godown_ix" ("godown_ix")
//       	 REFERENCES "min"."df_godown"
//       	ON DELETE  RESTRICT
//	, FOREIGN KEY "acyear_ix" ("acyear_ix")
//       	 REFERENCES "min"."df_acyear"
//       	ON DELETE  RESTRICT);
//
//grant all on "min"."tr_cutadv" to min_user;
// 
//
//
//CREATE TABLE "min"."tr_cutadv_detl"
//                      (
//			"cutadv_detl_ix" numeric(18,0), 
//			"cutadv_ix" numeric(18,0) NOT NULL ,
//			"slno" numeric(5,0) NOT NULL ,
//			"qlty_ix" numeric(18,0) NOT NULL ,
//			"inchal_detl_ix" numeric(18,0) not null,
//			"out_qlty_ix" numeric(18,0) NOT NULL ,
//			"no_of_reels"  numeric(10,0),
//			"fr_rls_slno"  numeric(10,0),
//			"to_rls_slno"  numeric(10,0),
//			"qnty" numeric(12,2),
//		   "cutt_comp"	varchar(15)
//              , PRIMARY KEY ("cutadv_detl_ix" )
//       , FOREIGN KEY "qlty_ix" ("qlty_ix"
//       ) REFERENCES "min"."df_qlty"
//       ON DELETE  RESTRICT
//	, FOREIGN KEY "out_qlty_ix" ("out_qlty_ix"
//       ) REFERENCES "min"."df_qlty"
//       ON DELETE  RESTRICT
//	, FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix"
//       ) REFERENCES "min"."tr_inchal_item_st"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "cutadv_ix" ("cutadv_ix"
//       ) REFERENCES "min"."tr_cutadv"
//       ON DELETE  RESTRICT
//       );
//
//grant all on "min"."tr_cutadv_detl" to min_user; 
//
////modified daily cutting detail
//
//CREATE TABLE "min"."tr_daily_cut_detl"
//                      (
//			"cut_detl_ix" 	numeric(18,0), 
//			"cut_ix" 	numeric(18,0) NOT NULL ,
//			"slno" 		numeric(5,0) NOT NULL ,
//			"qlty_ix" 	numeric(18,0) NOT NULL ,
//			"cutadv_detl_ix" numeric(18,0) NOT NULL ,
//			"no_of_reams"   numeric(12,2) NOT NULL	,		
//			"qnty" 		numeric(12,2),
//			"narration" varchar(100),
//			"cutt_comp" varchar(10) 
//              , PRIMARY KEY ("cut_detl_ix" )
//       , FOREIGN KEY "qlty_ix" ("qlty_ix"
//       ) REFERENCES "min"."df_qlty"
//       ON DELETE  RESTRICT	
//       , FOREIGN KEY "cut_ix" ("cut_ix"
//       ) REFERENCES "min"."tr_daily_cut"
//       ON DELETE  RESTRICT
//		, FOREIGN KEY "cutadv_detl_ix" ("cutadv_detl_ix"
//       ) REFERENCES "min"."tr_cutadv_detl"
//       ON DELETE  RESTRICT
//       );
//
//grant all on "min"."tr_daily_cut_detl" to min_user; 
//
////added table for recosilation pk matl
//
//CREATE TABLE "min"."df_pkgmatl_req"
//       (
//			"pk_ix" 				numeric(18,0) NOT NULL ,			
//			"item_type"			varchar(30) not null,
//			"mc_type"			varchar(30) not null,
//			"qnty"				numeric(12,4)
//         , PRIMARY KEY ("pk_ix")       
//       , unique ("item_type","mc_type")       
//       );
//grant all on "min"."df_pkgmatl_req" to min_user;
//
//
////26/01/00
//
//ALTER TABLE "min"."df_cust" ADD "insurance_yn" varchar(10);
//ALTER TABLE "min"."df_st" ADD "ins_rate" numeric(10,3);
//ALTER TABLE "min"."tr_inv_detl" ADD "add_disc_rate" numeric(12,3),
//       ADD "add_disc_amt" numeric(12,3);
//ALTER TABLE "min"."df_qlty" ADD "add_disc_pmt" numeric(12,2);
//
//ALTER TABLE "min"."df_qlty" ADD "tare_wt" numeric(10,3);
//
//ALTER TABLE "min"."tr_cutadv" ADD "load_key_no" varchar(15);
//
//ALTER TABLE "min"."tr_indent" ADD( "dealer_ix" numeric(18,0)
//				, FOREIGN KEY "dealer_ix" ("dealer_ix"
//       		) REFERENCES "min"."df_cust"
//       		ON DELETE  RESTRICT);
//
//ALTER TABLE "min"."tr_inchal_item_st" add 								
//								"assessable_rate" 	numeric(10,2)  ;
//
//ALTER TABLE "min"."tr_daily_cut" ADD "load_key_no" varchar(15);
//
//Create index "load_key_no_inchal" on min.tr_inchal_st ("load_key_no");
//
//Create index "load_key_no_ca" on min.tr_cutadv ("load_key_no");
//
//Create index "load_key_no_cut" on min.tr_daily_cut ("load_key_no");
//
//// 30/01/00
//
//ALTER TABLE "min"."tr_indent_detl" ADD "load_key_no" varchar(15);
//
//Create index "load_key_no_ind" on min.tr_indent_detl ("load_key_no");
//
////02/01/00
//
//ALTER TABLE "min"."df_ldg_type" ADD "ldg_title" varchar(100);

//ALTER TABLE "min"."tr_inchal_item_st" add 								
//				("rcpt_for" varchar(30),
//				 "co_no" varchar(30))  ;
//
//ALTER TABLE "min"."tr_cutadv_detl" add(
//				"indent_detl_ix" numeric(18,0),
//				"co_no" varchar(30),
//				 FOREIGN KEY "indent_detl_ix" ("indent_detl_ix"
//       		) REFERENCES "min"."tr_indent_detl"
//       		ON DELETE  RESTRICT);
//
//14/02/00

//CREATE TABLE "min"."df_holi"
//               (
//		"holi_ix" numeric(18,0),
//		"holi_dt" date NOT NULL ,
//              	"holi_detl" varchar(50),
//       		 PRIMARY KEY ("holi_ix"),
//		 unique("holi_dt"));
//grant all on "min"."df_holi" to min_user;

//ALTER TABLE "min"."tr_inv_detl" add "machine_type" varchar(30);

//update min.tr_inv_detl id,min.df_qlty q set
//	id.machine_type = 'SIMPLEX CUTTER' where 
// id.qlty_ix = q.qlty_ix and q.qlty_ream_wt > 2.3;

update min.tr_inchal_item_st id,min.df_qlty q set
	id.rcpt_for = 'SIMPLEX CUTTER' where 
 id.qlty_ix = q.qlty_ix and q.qlty_mill_code <> '3071' and
id.rcpt_for is null;

update min.tr_inchal_item_st id,min.df_qlty q set
	id.rcpt_for = 'WOMACO' where 
 id.qlty_ix = q.qlty_ix and q.qlty_mill_code = '3071' and
id.rcpt_for is null;







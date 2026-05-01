// drop table "min"."ti_py_paysum_co" ;
// drop table "min"."ti_py_paysum" ;
// drop table "min"."ti_py_advadj";
// drop table "min"."ti_py_pay" ;
// drop table "min"."tr_py_adv" ;
// drop table "min"."df_fa_post" ;
 drop table "min"."tr_py_att" ;
 drop table "min"."df_py_prd" ;
 drop table "min"."df_py_leave" ;
 drop table "min"."df_py_emp_detl" ;  
 drop table "min"."df_py_emp" ; 
 drop table "min"."df_py_codept" ;
 drop table "min"."tr_py_daily_att" ; 
 drop table "min"."df_holiday" ; 
 drop table "min"."df_book";


//Co dept Info

CREATE TABLE "min"."df_py_codept"
				("min_uid" 			varchar(50)  DEFAULT current user,
				"min_mid" 			varchar(50)  ,
				"min_stat" 			varchar(50)  ,
				"codept_ix" 		numeric(18,0) NOT NULL ,
				"codept_cd" 		varchar(15)  ,
				"codept_title" 	varchar(50) NOT NULL ,
				"co_ix" 				numeric(18,0)  NOT NULL,
				"co_epf_no" 		varchar(50)  ,
				"empe_epf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empe_epf_max_amt" 		numeric(12,2) NOT NULL ,
				"empr_epf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empr_epf_max_amt" 		numeric(12,2) NOT NULL ,
				"empe_lwf_amt" 			numeric(12,2) NOT NULL ,
				"empr_lwf_amt" 			numeric(12,2) NOT NULL ,
				"co_fpf_no" 				varchar(50)  ,
				"empe_fpf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empe_fpf_max_amt" 		numeric(12,2) NOT NULL ,
				"empr_fpf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empr_fpf_max_amt" 		numeric(12,2) NOT NULL ,
				"co_ppf_no" 				varchar(50)  ,
				"empe_ppf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empe_ppf_max_amt" 		numeric(12,2) NOT NULL ,
				"empr_ppf_ded_rate" 		numeric(12,2) NOT NULL ,
				"empr_ppf_max_amt" 		numeric(12,2) NOT NULL ,
				"co_esi_no" 				varchar(50)  ,
				"empe_esi_ded_rate" 		numeric(12,2) NOT NULL ,
				"empe_esi_max_amt" 		numeric(12,2) NOT NULL ,
				"empr_esi_ded_rate" 		numeric(12,2) NOT NULL ,
				"empr_esi_max_amt" 		numeric(12,2) NOT NULL ,
				"co_it_tds_no" 			varchar(50)  ,
				"co_ptax_enr_no" 			varchar(50)  ,
				"co_ptax_reg_no"			varchar(50)  ,
				"epf_adm_chrg_rate" 		numeric(12,2) NOT NULL ,
				"epf_adm_chrg_max_amt" 	numeric(12,2) NOT NULL ,
				"edli_rate" 				numeric(12,2) NOT NULL ,
				"edli_rate_max_amt" 		numeric(12,2) NOT NULL ,
				"edli_adm_chrg_rate" 	numeric(12,2) NOT NULL ,
				"edli_adm_chrg_max_amt" numeric(12,2) NOT NULL 
				, PRIMARY KEY ("codept_ix")
				, FOREIGN KEY "df_py_codept_f1" ("co_ix"
				) REFERENCES "min"."df_co"
				ON DELETE  RESTRICT
				);
   grant all on "min"."df_py_codept" to min_user ; 

//Holiday Info

CREATE TABLE "min"."df_holiday"
			("min_uid" 		varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"holi_ix" 		numeric(18,0) NOT NULL ,                     
			"holi_dt" 		date  ,
			"reason"			varchar(150)  
			,unique("holi_dt")
			, PRIMARY KEY ("holi_ix")
			);

grant all on "min"."df_holiday" to min_user ; 



CREATE TABLE "min"."df_book"
			("min_uid" 			varchar(50)  DEFAULT current user,
			"min_mid" 			varchar(50)  ,
			"min_stat" 			varchar(50)  ,
			"book_ix" 		numeric(18,0) NOT NULL ,
			"book_cd"  		varchar(15),
			"book_title" 	varchar(50) NOT NULL ,			
			"note"            varchar(200)  
			, PRIMARY KEY ("book_ix"));

grant all on "min"."df_book" to min_user ;

CREATE TABLE "min"."df_py_emp"
				 ("min_uid" 		varchar(50)  DEFAULT current user,
				"min_mid" 			varchar(50)  ,
				"min_stat" 			varchar(50)  ,
				"emp_ix" 			numeric(18,0) NOT NULL ,
				"codept_ix" 		numeric(18,0) NOT NULL ,
				"emp_cd" 			varchar(15)  ,
				"emp_full_name" 	varchar(90) NOT NULL ,
				"emp_fname" 		varchar(30)  ,
				"emp_mname" 		varchar(30)  ,
				"emp_lname" 		varchar(30)  ,
				"emp_type"  		varchar(15)  ,
				"permanent" 		varchar(3)   ,
				"in_service" 		varchar(3)  ,				
				"book_ix"			numeric(18,0)  ,				
				"fathr_husb_name" varchar(90)  ,
				"nominee_name" 	varchar(90)  ,
				"addr" 				varchar(500)  ,
				"house_no"			varchar(50)  ,
				"mari_status" 		varchar(10)  ,
				"sex" 				varchar(10)  ,
				"edu_qual" 			varchar(200)  ,
				"dt_of_birth" 		date  ,
				"prev_empl" 		varchar(500)  ,
				"experience" 		varchar(200)  ,
				"dt_of_join" 		date  ,
				"dt_of_ter" 		date  ,
				"desig" 				varchar(50)  ,
				"epf_ded_flg" 		varchar(3)  ,
				"lwf_ded_flg" 		varchar(3)  ,
				"epf_reg_no" 		varchar(50)  ,
				"fpf_ded_flg" 		varchar(3)  ,
				"fpf_reg_no" 		varchar(50)  ,
				"ppf_ded_flg" 		varchar(3)  ,
				"ppf_reg_no" 		varchar(50)  ,
				"esi_ded_flg" 		varchar(3)  ,
				"esi_reg_no" 		varchar(50)  ,
				"ptax_ded_flg" 	varchar(3)  ,
				"ptax_reg_no" 		varchar(50)  ,
				"itax_ded_flg" 	varchar(3)  ,
				"itax_pa_no" 		varchar(50)  ,                     
				"cost_ix" 			numeric(18,0) ,				
				"pay_of_post" 		varchar(10),
				"slno"			   numeric(5,0) ,
       		"emp_group"			varchar(50) ,
       		"adult"			   varchar(10) ,		     
				"othrs_part" 		varchar(200),
				"lic_prm"			numeric(12,2),
				"lic_ded_flg" 		varchar(3)  ,
				"rev_stmp_ded_flg" varchar(3)  ,
				"comp_1_rate" 		numeric(12,2)  ,
				"comp_2_rate" 		numeric(12,2)  ,
				"comp_3_rate" 		numeric(12,2)  ,
				"comp_4_rate" 		numeric(12,2)  ,
				"comp_5_rate" 		numeric(12,2)  ,
				"othrs_rate" 		numeric(12,2)  ,
				"food_stuff_rate" numeric(12,2)  ,
				"food_stuff_bassis" varchar(15)
				, PRIMARY KEY ("emp_ix")
				, FOREIGN KEY "codept_ix" ("codept_ix"
				) REFERENCES "min"."df_py_codept"
				ON DELETE  RESTRICT
				, FOREIGN KEY "cost_ix" ("cost_ix"
				) REFERENCES "min"."df_cost"
				ON DELETE  RESTRICT							
				, FOREIGN KEY "book_ix" ("book_ix"
				) REFERENCES "min"."df_book"
				ON DELETE  RESTRICT				
				);
    
 grant all on "min"."df_py_emp" to min_user ;

create unique index emp_cd on min.df_py_emp(emp_cd);

//emp dependent

CREATE TABLE "min"."df_py_emp_detl"
				 (
				"emp_detl_ix" 			numeric(18,0) NOT NULL ,
				"emp_ix" 				numeric(18,0) NOT NULL ,
				"slno"				   numeric(5,0) NOT NULL ,
				"name" 					varchar(90) NOT NULL ,
				"dt_of_birth"			date
				, PRIMARY KEY ("emp_detl_ix")
				, FOREIGN KEY "emp_ix" ("emp_ix"
				) REFERENCES "min"."df_py_emp"
				ON DELETE  RESTRICT
				);
grant all on "min"."df_py_emp_detl" to min_user ;
  

CREATE TABLE "min"."df_py_leave"
			 ("min_uid" 	varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"leave_ix" 		numeric(18,0) NOT NULL ,
			"emp_ix" 		numeric(18,0) NOT NULL ,
			"codept_ix" 	numeric(18,0) NOT NULL ,
			"from_dt" 		date NOT NULL ,
			"pl_bal" 		numeric(5,2) NOT NULL ,
			"cl_bal" 		numeric(5,2) NOT NULL ,
			"sl_bal" 		numeric(5,2) NOT NULL ,
			"ml_bal" 		numeric(5,2) NOT NULL ,
			"valid_upto" 	date,
			"pl_rate"		numeric(12,2) ,
			"sl_rate"		numeric(12,2) ,
			"ml_rate"		numeric(12,2) 
			, PRIMARY KEY ("leave_ix")
			, FOREIGN KEY "codept_ix" ("codept_ix"
			) REFERENCES "min"."df_py_codept"
			ON DELETE  RESTRICT
			, FOREIGN KEY "emp_ix" ("emp_ix"
			) REFERENCES "min"."df_py_emp"
			ON DELETE  RESTRICT
			);
 
CREATE UNIQUE INDEX "df_py_leave unique (emp_ix,from_dt)"
        ON "min"."df_py_leave"
        ("emp_ix" ,
       "from_dt" );
  
grant all on "min"."df_py_leave" to min_user ; 

CREATE TABLE "min"."df_py_prd"
			("min_uid" 		varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"prd_ix" 		numeric(18,0) NOT NULL ,
			"prd_title" 	varchar(50) NOT NULL ,
			"prd_fr_dt" 	date  ,
			"prd_to_dt" 	date  ,
			"prd_no_days" 	numeric(5,2) NOT NULL
			, PRIMARY KEY ("prd_ix"));

grant all on "min"."df_py_prd" to min_user ; 



CREATE TABLE "min"."tr_py_daily_att"
			 ("min_uid" 		varchar(50)  DEFAULT current user,
			"min_mid" 			varchar(50)  ,
			"min_stat" 			varchar(50)  ,
			"att_ix" 			numeric(18,0) NOT NULL ,
			"emp_ix" 			numeric(18,0) NOT NULL ,
			"att_date" 			date NOT NULL ,
			"part_of_day" 		numeric(5,2),
			"pay_of_post"		varchar(10),
			"pluck_qnty"		numeric(10,2),
			"extra_rate_qnty" numeric(10,2),
			"section_ix" 		numeric(18,0),
			"cost_ix"			numeric(18,0),
			"basic_rate"  		numeric(12,2) ,
			"extra_rate" 		numeric(12,2) ,					     
			"extra_amt" 		numeric(12,2) ,
			"pay_of_post_amt"	numeric(12,2) ,
			"leave_amt"			numeric(12,2) ,
			"net_amt" 			numeric(12,2),
			"att_type"  		varchar(15)
			, PRIMARY KEY ("att_ix")
			, FOREIGN KEY "emp_ix" ("emp_ix"
			) REFERENCES "min"."df_py_emp"
			ON DELETE  RESTRICT			
			, FOREIGN KEY "cost_ix" ("cost_ix"
			) REFERENCES "min"."df_cost"
			ON DELETE  RESTRICT
			, FOREIGN KEY "section_ix" ("section_ix"
			) REFERENCES "min"."df_section"
			ON DELETE  RESTRICT
			);

 grant all on "min"."tr_py_daily_att" to min_user ;

CREATE TABLE "min"."tr_py_att"
			 ("min_uid" 	varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"att_ix" 		numeric(18,0) NOT NULL ,
			"emp_ix" 		numeric(18,0) NOT NULL ,
			"prd_ix" 		numeric(18,0) NOT NULL ,
			"reg_att" 		numeric(5,2) NOT NULL ,
			"reg_pl" 		numeric(5,2) NOT NULL ,
			"reg_cl" 		numeric(5,2) NOT NULL ,
			"reg_sl" 		numeric(5,2) NOT NULL ,
			"reg_ot" 		numeric(6,2) NOT NULL ,
			"reg_ml" 		numeric(5,2) NOT NULL ,
			"reg_lwop" 		numeric(5,2) NOT NULL ,
			"reg_sl_wop"	numeric(5,2),
			"earn_amt" 		numeric(12,2) ,
			"sl_rate"		numeric(12,2) ,
			"ml_rate"		numeric(12,2) ,
			"pl_rate"		numeric(12,2) ,			
			"slml_amt"		numeric(12,2) ,
			"pl_amt"			numeric(12,2) ,			
			"wages_amt"		numeric(12,2) ,
			"khurcha_amt"	numeric(12,2) ,
			"unauth_abs" 	numeric(5,2) NOT NULL ,
			"oth_adj" 		numeric(6,2) NOT NULL ,
			"it_ded" 		numeric(6,2) NOT NULL 			
			, PRIMARY KEY ("att_ix")
			, FOREIGN KEY "emp_ix" ("emp_ix"
			) REFERENCES "min"."df_py_emp"
			ON DELETE  RESTRICT
			, FOREIGN KEY "prd_ix" ("prd_ix"
			) REFERENCES "min"."df_py_prd"
			ON DELETE  RESTRICT
			);

 grant all on "min"."tr_py_att" to min_user ; 

/////////////////////////////////////////////////

//Header for advance (Khurcha)

//CREATE TABLE "min"."tr_py_adv_hdr"
//			("min_uid" 	varchar(50)  DEFAULT current user,
//			"min_mid" 		varchar(50)  ,
//			"min_stat" 		varchar(50)  ,
//			"adv_hdr_ix"	numeric(18,0) NOT NULL ,
//			"adv_type" 		varchar(50) ,
//			"adv_dt" 		date  ,
//			"book_ix"		numeric(18,0) NOT NULL ,
//			"emp_ix" 		numeric(18,0)  ,
//			"co_ix" 			numeric(18,0)  ,					
//			"pb_ix" 			numeric(18,0)  ,
//			"fa_ix" 			numeric(18,0)  ,
//			"emp_ac_ix" 	numeric(18,0)  ,
//			"cr_ac_ix" 		numeric(18,0)  ,
//			"cq_no" 			varchar(20)  ,
//			"ref_no" 		varchar(15),
//			"tot_adv_amt"	numeric(12,2),
//			"narration" 	varchar(500)  ,
//			"notes" 			varchar(100)  
//			, PRIMARY KEY ("adv_hdr_ix")			
//			, FOREIGN KEY "emp_ix" ("emp_ix"
//			) REFERENCES "min"."df_py_emp"
//			ON DELETE  RESTRICT
//			, FOREIGN KEY "co_ix" ("co_ix"
//			) REFERENCES "min"."df_co"
//			ON DELETE  RESTRICT
//			, FOREIGN KEY "book_ix" ("book_ix"
//			) REFERENCES "min"."df_book"
//			ON DELETE  RESTRICT
//			);
//grant all on  "min"."tr_py_adv_hdr" to min_user;

CREATE TABLE "min"."tr_py_khurcha"
			("min_uid" 	varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"khurcha_ix"	numeric(18,0) NOT NULL ,
			"ref_no" 		varchar(15),			
			"docdt" 			date  ,
			"book_ix"		numeric(18,0) NOT NULL ,			
			"co_ix" 			numeric(18,0)  ,					
			"pb_ix" 			numeric(18,0)  ,
			"fa_ix" 			numeric(18,0)  ,			
			"cr_ac_ix" 		numeric(18,0)  ,			
			"tot_amt"		numeric(12,2),
			"narration" 	varchar(500)  
			, PRIMARY KEY ("khurcha_ix")
			, FOREIGN KEY "co_ix" ("co_ix"
			) REFERENCES "min"."df_co"
			ON DELETE  RESTRICT
			, FOREIGN KEY "book_ix" ("book_ix"
			) REFERENCES "min"."df_book"
			ON DELETE  RESTRICT
			);
grant all on  "min"."tr_py_khurcha" to min_user;

CREATE TABLE "min"."tr_py_khurcha_detl"
				 (
				"khurcha_ix" 		numeric(18,0) ,
				"khurcha_detl_ix" numeric(18,0) NOT NULL ,
				"slno"			numeric(5,0) ,
				"emp_ix" 		numeric(18,0) NOT NULL ,				
				"amt" 			numeric(12,2)  				
	  , PRIMARY KEY ("khurcha_detl_ix")	
	, FOREIGN KEY "emp_ix" ("emp_ix"
	) REFERENCES "min"."df_py_emp"
	ON DELETE  RESTRICT
	, FOREIGN KEY "khurcha_ix" ("khurcha_ix"
	) REFERENCES "min"."tr_py_khurcha"
	ON DELETE  RESTRICT
	);
	
grant all on "min"."tr_py_khurcha_detl" to min_user ;

 
CREATE TABLE "min"."tr_py_adv"
				 ("min_uid" 	varchar(50)  DEFAULT current user,
				"min_mid" 		varchar(50)  ,
				"min_stat" 		varchar(50)  ,
				"adv_hdr_ix" 	numeric(18,0) ,
				"adv_ix" 		numeric(18,0) NOT NULL ,
				"emp_ix" 		numeric(18,0) NOT NULL ,
				"codept_ix" 	numeric(18,0),
				"adv_dt" 		date  ,
				"adv_type" 		varchar(50)  ,
				"adv_amt" 		numeric(12,2)  ,
				"adv_inst_amt" numeric(12,2) NOT NULL ,
				"narration" 	varchar(2000)  ,
				"notes" 			varchar(500)  ,
				"co_ix" 			numeric(18,0)  ,
				"site_ix" 		numeric(18,0)  ,
				"pb_ix" 			numeric(18,0)  ,
				"fa_ix" 			numeric(18,0)  ,
				"emp_ac_ix" 	numeric(18,0)  ,
				"cr_ac_ix" 		numeric(18,0)  ,
				"cq_no" 			varchar(20)  ,
				"ref_no" 		varchar(15)
	  , PRIMARY KEY ("adv_ix")
	, FOREIGN KEY "df_py_adv_f2" ("codept_ix"
	) REFERENCES "min"."df_py_codept"
	ON DELETE  RESTRICT
	, FOREIGN KEY "tr_py_adv_f1" ("emp_ix"
	) REFERENCES "min"."df_py_emp"
	ON DELETE  RESTRICT
	, FOREIGN KEY "adv_hdr_ix" ("adv_hdr_ix"
	) REFERENCES "min"."tr_py_adv_hdr"
	ON DELETE  RESTRICT
	);
	
grant all on "min"."tr_py_adv" to min_user ;



CREATE TABLE "min"."ti_py_pay"
				 ("min_uid" 	varchar(50)  DEFAULT current user,
				"min_mid" 		varchar(50)  ,
				"min_stat" 		varchar(50)  ,
				"pc_ix" 			numeric(18,0) NOT NULL ,
				"emp_ix" 		numeric(18,0) NOT NULL ,
				"prd_ix" 		numeric(18,0) NOT NULL ,
				"att_ix" 		numeric(18,0) NOT NULL ,
				"codept_ix" 	numeric(18,0) NOT NULL ,
				"comp_1_ba" 	numeric(12,2)  ,
				"comp_1_amt" 	numeric(12,2)  ,
				"comp_1_rate" 	numeric(12,2)  ,
				"comp_2_ba" 	numeric(12,2)  ,
				"comp_2_rate" 	numeric(12,2)  ,
				"comp_2_amt" 	numeric(12,2)  ,
				"comp_3_ba" 	numeric(12,2)  ,
				"comp_3_rate" 	numeric(12,2)  ,
				"comp_3_amt" 	numeric(12,2)  ,
				"comp_4_ba" 	numeric(12,2)  ,
				"comp_4_rate" 	numeric(12,2)  ,
				"comp_4_amt" 	numeric(12,2)  ,
				"comp_5_ba" 	numeric(12,2)  ,
				"comp_5_rate" 	numeric(12,2)  ,
				"comp_5_amt" 	numeric(12,2)  ,
				"othrs_ba" 		numeric(12,2)  ,
				"othrs_rate" 	numeric(12,2)  ,
				"othrs_amt" 	numeric(12,2)  ,
				"wages_amt"		numeric(12,2)  ,
				"med_lv_amt"	numeric(12,2)  ,
				"ptax_ba" 		numeric(12,2)  ,
				"ptax_amt" 		numeric(12,2)  ,
				"itax_ba" 		numeric(12,2)  ,
				"itax_amt" 		numeric(12,2)  ,
				"empe_epf_ba" 	numeric(12,2)  ,
				"empe_epf_rate" 	numeric(12,2)  ,
				"empe_epf_amt" 	numeric(12,2)  ,
				"empr_epf_ba" 		numeric(12,2)  ,
				"empr_epf_rate" 	numeric(12,2)  ,
				"empr_epf_amt" 	numeric(12,2)  ,
				"empe_fpf_ba" 		numeric(12,2)  ,
				"empe_fpf_rate" 	numeric(12,2)  ,
				"empe_fpf_amt" 	numeric(12,2)  ,
				"empr_fpf_ba" 		numeric(12,2)  ,
				"empr_fpf_rate" 	numeric(12,2)  ,
				"empr_fpf_amt" 	numeric(12,2)  ,
				"empe_ppf_ba" 		numeric(12,2)  ,
				"empe_ppf_rate" 	numeric(12,2)  ,
				"empe_ppf_amt" 	numeric(12,2)  ,
				"empr_ppf_ba" 		numeric(12,2)  ,
				"empr_ppf_rate" 	numeric(12,2)  ,
				"empr_ppf_amt" 	numeric(12,2)  ,
				"empe_esi_ba" 		numeric(12,2)  ,
				"empe_esi_rate" 	numeric(12,2)  ,
				"empe_esi_amt" 	numeric(12,2)  ,
				"empr_esi_ba" 		numeric(12,2)  ,
				"empr_esi_rate" 	numeric(12,2)  ,
				"empr_esi_amt" 	numeric(12,2)  ,
				"emp_tot_earn" 	numeric(12,2)  ,
				"emp_tot_ded" 		numeric(12,2)  ,
				"emp_tot_pay" 		numeric(12,2)  ,
				"oth_adj" 			numeric(12,2)  ,
				"adv_ded" 			numeric(12,2)  ,
				"emp_lwf_amt" 		numeric(12,2)  ,
				"empr_lwf_amt" 	numeric(12,2)  ,
				"lic_prm"			numeric(12,2)  ,
				"khurcha_amt"		numeric(12,2) ,
				"rev_stmp_amt"		numeric(12,2)  ,
				"emp_net_pay" 		numeric(12,2)  ,
				"food_stuff_rate" numeric(12,2)  ,
				"food_stuff_amt"	numeric(12,2)  ,
				"mode_of_pay" 		varchar(10)  ,
				"cheque_no" 		varchar(20)  ,
				"amount" 			numeric(12,2)  ,
				"ch_date" 			date  ,
				"is_bank_br" 		varchar(50)  ,				
				"fa_ix" 				numeric(18,0)  ,
				"pmnt_ac_ix" 		numeric(18,0)  ,
				"pb_ix_2" 			numeric(18,0)  ,
				"fa_ix_2" 			numeric(18,0)  ,
				"pmnt_ac_ix_2" 	numeric(18,0)  ,
				"mode_of_pay_2" 	varchar(10)  ,
				"cheque_no_2" 		varchar(20)  ,
				"amount_2" 			numeric(12,2)  ,
				"ch_date_2" 		date
	  , PRIMARY KEY ("pc_ix")
	, FOREIGN KEY "df_py_pay_f4" ("codept_ix"
	) REFERENCES "min"."df_py_codept"
	ON DELETE  RESTRICT
	, FOREIGN KEY "ti_py_pay_f1" ("emp_ix"
	) REFERENCES "min"."df_py_emp"
	ON DELETE  RESTRICT
	, FOREIGN KEY "ti_py_pay_f2" ("prd_ix"
	) REFERENCES "min"."df_py_prd"
	ON DELETE  RESTRICT
	, FOREIGN KEY "ti_py_pay_f3" ("att_ix"
	) REFERENCES "min"."tr_py_att"
	ON DELETE  RESTRICT
	);

grant all on "min"."ti_py_pay" to min_user ;

   CREATE TABLE "min"."ti_py_advadj"
			 ("min_uid" 	varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"advadj_ix" 	numeric(18,0) NOT NULL ,
			"emp_ix" 		numeric(18,0) NOT NULL ,
			"adv_ix" 		numeric(18,0) NOT NULL ,
			"pc_ix" 			numeric(18,0) NOT NULL ,
			"prd_ix" 		numeric(18,0) NOT NULL ,
			"codept_ix" 	numeric(18,0) NOT NULL ,
			"advadj_dt" 	date  ,
			"advadj_amt" 	numeric(12,2)  ,
			"co_ix" 			numeric(18,0)  ,                     
			"pb_ix" 			numeric(18,0)  ,
			"site_ix" 			numeric(18,0)  ,
			"fa_ix" 			numeric(18,0)  ,
			"emp_ac_ix" 	numeric(18,0)  ,
			"dr_ac_ix" 		numeric(18,0)
			, PRIMARY KEY ("advadj_ix")
			, FOREIGN KEY "codept_ix" ("codept_ix"
			) REFERENCES "min"."df_py_codept"
			ON DELETE  RESTRICT
			, FOREIGN KEY "emp_ix" ("emp_ix"
			) REFERENCES "min"."df_py_emp"
			ON DELETE  RESTRICT
			, FOREIGN KEY "prd_ix" ("prd_ix"
			) REFERENCES "min"."df_py_prd"
			ON DELETE  RESTRICT
			, FOREIGN KEY "pc_ix" ("pc_ix"
			) REFERENCES "min"."ti_py_pay"
			ON DELETE  RESTRICT
			, FOREIGN KEY "adv_ix" ("adv_ix"
			) REFERENCES "min"."tr_py_adv"
			ON DELETE  RESTRICT
			);
   grant all on "min"."ti_py_advadj" to min_user ;

CREATE TABLE "min"."ti_py_paysum"
			("min_uid" 			varchar(50)  DEFAULT current user,
			"min_mid" 			varchar(50)  ,
			"min_stat"			varchar(50)  ,
			"paysum_ix" 		numeric(18,0) NOT NULL ,
			"prd_ix" 			numeric(18,0) NOT NULL ,
			"codept_ix" 			numeric(18,0) NOT NULL ,
			"epf_adm_chrg_ba" 	numeric(12,2) NOT NULL ,
			"epf_adm_chrg_rate" 	numeric(12,2) NOT NULL ,
			"epf_adm_chrg_amt" 	numeric(12,2) NOT NULL ,
			"edli_ba" 				numeric(12,2) NOT NULL ,
			"edli_rate" 			numeric(12,2) NOT NULL ,
			"edli_rate_amt" 		numeric(12,2) NOT NULL ,
			"edli_adm_chrg_ba" 	numeric(12,2) NOT NULL ,
			"edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
			"edli_adm_chrg_amt" 	numeric(12,2) NOT NULL ,
			"co_ix" 					numeric(18,0)  ,
			"comp_1_amt" 			numeric(12,2)  ,
			"comp_2_amt" 			numeric(12,2)  ,
			"comp_3_amt" 			numeric(12,2)  ,
			"comp_4_amt" 			numeric(12,2)  ,
			"comp_5_amt" 			numeric(12,2)  ,
			"othrs_amt" 			numeric(12,2)  ,
			"ptax_amt" 				numeric(12,2)  ,
			"itax_amt" 				numeric(12,2)  ,
			"empe_epf_amt" 		numeric(12,2)  ,
			"empr_epf_amt" 		numeric(12,2)  ,
			"empe_fpf_amt" 		numeric(12,2)  ,
			"empr_fpf_amt" 		numeric(12,2)  ,
			"empe_ppf_amt" 		numeric(12,2)  ,
			"empr_ppf_amt" 		numeric(12,2)  ,
			"empe_esi_amt" 		numeric(12,2)  ,
			"empr_esi_amt" 		numeric(12,2)  ,
			"emp_tot_earn" 		numeric(12,2)  ,
			"emp_tot_ded" 			numeric(12,2)  ,
			"emp_tot_pay" 			numeric(12,2)  ,
			"oth_adj" 				numeric(12,2)  ,
			"adv_ded" 				numeric(12,2)  ,
			"emp_net_pay" 			numeric(12,2)  ,
			"emp_lwf_amt" 			numeric(12,2)  ,
			"empr_lwf_amt" 		numeric(12,2)  ,
			"wages_amt"				numeric(12,2)  ,
			"rev_stmp_amt"			numeric(12,2)  ,
			"lic_prm"				numeric(12,2)  ,
			"khurcha_amt"			numeric(12,2)  ,
			"fa_ix" numeric(18,0)
			, PRIMARY KEY ("paysum_ix")
			, FOREIGN KEY "ti_py_paysum_f3" ("codept_ix"
			) REFERENCES "min"."df_py_codept"
			ON DELETE  RESTRICT
			, FOREIGN KEY "ti_py_paysum_f1" ("prd_ix"
			) REFERENCES "min"."df_py_prd"
			ON DELETE  RESTRICT
			);
 
  grant all on "min"."ti_py_paysum" to min_user ;

CREATE TABLE "min"."ti_py_paysum_co"
			 ("min_uid" 			varchar(50)  DEFAULT current user,
			"min_mid"				varchar(50)  ,
			"min_stat" 				varchar(50)  ,
			"paysum_co_ix" 		numeric(18,0) NOT NULL ,
			"prd_ix" 				numeric(18,0) NOT NULL ,
			"co_ix" 					numeric(18,0) NOT NULL ,
			"epf_adm_chrg_ba" 	numeric(12,2) NOT NULL ,
			"epf_adm_chrg_rate"  numeric(12,2) NOT NULL ,
			"epf_adm_chrg_amt" 	numeric(12,2) NOT NULL ,
			"edli_ba" 				numeric(12,2) NOT NULL ,
			"edli_rate" 			numeric(12,2) NOT NULL ,
			"edli_rate_amt" 		numeric(12,2) NOT NULL ,
			"edli_adm_chrg_ba" 	numeric(12,2) NOT NULL ,
			"edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
			"edli_adm_chrg_amt" 	numeric(12,2) NOT NULL
			, PRIMARY KEY ("paysum_co_ix")
			, FOREIGN KEY "co_ix" ("co_ix"
			) REFERENCES "min"."df_co"
			ON DELETE  RESTRICT
			, FOREIGN KEY "prd_ix" ("prd_ix"
			) REFERENCES "min"."df_py_prd"
			ON DELETE  RESTRICT
			);

 grant all on "min"."ti_py_paysum_co" to min_user ;
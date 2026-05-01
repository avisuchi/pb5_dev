// drop table "min"."ti_py_paysum_co" ;
// drop table "min"."ti_py_paysum" ;
// drop table "min"."ti_py_advadj";
// drop table "min"."ti_py_pay" ;
// drop table "min"."tr_py_adv" ;
// drop table "min"."df_fa_post" ;
// drop table "min"."tr_py_att" ;
// drop table "min"."df_py_prd" ;
// drop table "min"."df_py_leave" ; 
// drop table "min"."df_py_emp" ; 
// drop table "min"."df_py_codept" ; 


CREATE TABLE "min"."df_py_codept"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "codept_cd" varchar(15)  ,
                     "codept_title" varchar(50) NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "co_epf_no" varchar(50)  ,
                     "empe_epf_ded_rate" numeric(12,2) NOT NULL ,
                     "empe_epf_max_amt" numeric(12,2) NOT NULL ,
                     "empr_epf_ded_rate" numeric(12,2) NOT NULL ,
                     "empr_epf_max_amt" numeric(12,2) NOT NULL ,
                     "empe_lwf_amt" numeric(12,2) NOT NULL ,
                     "empr_lwf_amt" numeric(12,2) NOT NULL ,
                     "co_fpf_no" varchar(50)  ,
                     "empe_fpf_ded_rate" numeric(12,2) NOT NULL ,
                     "empe_fpf_max_amt" numeric(12,2) NOT NULL ,
                     "empr_fpf_ded_rate" numeric(12,2) NOT NULL ,
                     "empr_fpf_max_amt" numeric(12,2) NOT NULL ,
                     "co_ppf_no" varchar(50)  ,
                     "empe_ppf_ded_rate" numeric(12,2) NOT NULL ,
                     "empe_ppf_max_amt" numeric(12,2) NOT NULL ,
                     "empr_ppf_ded_rate" numeric(12,2) NOT NULL ,
                     "empr_ppf_max_amt" numeric(12,2) NOT NULL ,
                     "co_esi_no" varchar(50)  ,
                     "empe_esi_ded_rate" numeric(12,2) NOT NULL ,
                     "empe_esi_max_amt" numeric(12,2) NOT NULL ,
                     "empr_esi_ded_rate" numeric(12,2) NOT NULL ,
                     "empr_esi_max_amt" numeric(12,2) NOT NULL ,
                     "co_it_tds_no" varchar(50)  ,
                     "co_ptax_enr_no" varchar(50)  ,
                     "co_ptax_reg_no" varchar(50)  ,
                     "epf_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "epf_adm_chrg_max_amt" numeric(12,2) NOT NULL ,
                     "edli_rate" numeric(12,2) NOT NULL ,
                     "edli_rate_max_amt" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_max_amt" numeric(12,2) NOT NULL ,
                     "comp_1_title" varchar(30)  ,
                     "comp_2_title" varchar(30)  ,
                     "comp_3_title" varchar(30)  ,
                     "comp_4_title" varchar(30)  ,
                     "comp_5_title" varchar(30)
              , PRIMARY KEY ("codept_ix")
       , FOREIGN KEY "df_py_codept_f1" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       );
   grant all on "min"."df_py_codept" to min_user ; 

CREATE TABLE "min"."df_py_emp"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "emp_cd" varchar(15)  ,
                     "emp_full_name" varchar(90) NOT NULL ,
                     "emp_fname" varchar(30) NOT NULL ,
                     "emp_mname" varchar(30)  ,
                     "emp_lname" varchar(30)  ,
                     "fathr_husb_name" varchar(90)  ,
                     "nominee_name" varchar(90)  ,
                     "addr" varchar(500)  ,
                     "mari_status" varchar(10)  ,
                     "sex" varchar(10)  ,
                     "edu_qual" varchar(200)  ,
                     "dt_of_birth" date  ,
                     "prev_empl" varchar(500)  ,
                     "experience" varchar(200)  ,
                     "dt_of_join" date  ,
                     "dt_of_ter" date  ,
                     "desig" varchar(50)  ,
                     "epf_ded_flg" varchar(3)  ,
                     "lwf_ded_flg" varchar(3)  ,
                     "epf_reg_no" varchar(50)  ,
                     "fpf_ded_flg" varchar(3)  ,
                     "fpf_reg_no" varchar(50)  ,
                     "ppf_ded_flg" varchar(3)  ,
                     "ppf_reg_no" varchar(50)  ,
                     "esi_ded_flg" varchar(3)  ,
                     "esi_reg_no" varchar(50)  ,
                     "ptax_ded_flg" varchar(3)  ,
                     "ptax_reg_no" varchar(50)  ,
                     "itax_ded_flg" varchar(3)  ,
                     "itax_pa_no" varchar(50)  ,
                     "ac_ix" numeric(18,0)  ,
                     "comp_1_rate" numeric(12,2) NOT NULL ,
                     "comp_2_rate" numeric(12,2) NOT NULL ,
                     "comp_3_rate" numeric(12,2) NOT NULL ,
                     "comp_4_rate" numeric(12,2) NOT NULL ,
                     "comp_5_rate" numeric(12,2) NOT NULL ,
                     "othrs_rate" numeric(12,2) NOT NULL ,
                     "othrs_part" varchar(200)  
              , PRIMARY KEY ("emp_ix")
       , FOREIGN KEY "df_py_emp_f1" ("codept_ix"
       ) REFERENCES "min"."df_py_codept"
       ON DELETE  RESTRICT
       );
    
 grant all on "min"."df_py_emp" to min_user ;  

CREATE TABLE "min"."df_py_leave"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "leave_ix" numeric(18,0) NOT NULL ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "from_dt" date NOT NULL ,
                     "pl_bal" numeric(5,2) NOT NULL ,
                     "cl_bal" numeric(5,2) NOT NULL ,
                     "sl_bal" numeric(5,2) NOT NULL ,
                     "ml_bal" numeric(5,2) NOT NULL ,
                     "valid_upto" date
              , PRIMARY KEY ("leave_ix")
       , FOREIGN KEY "df_py_leave_f2" ("codept_ix"
       ) REFERENCES "min"."df_py_codept"
       ON DELETE  RESTRICT
       , FOREIGN KEY "df_py_leave_f1" ("emp_ix"
       ) REFERENCES "min"."df_py_emp"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_py_leave unique (emp_ix,from_dt)"
        ON "min"."df_py_leave"
        ("emp_ix" ,
       "from_dt" );
  
 grant all on "min"."df_py_leave" to min_user ; 

CREATE TABLE "min"."df_py_prd"
               ("min_uid" varchar(50)  DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "prd_ix" numeric(18,0) NOT NULL ,
              "prd_title" varchar(50) NOT NULL ,
              "prd_fr_dt" date  ,
              "prd_to_dt" date  ,
              "prd_no_days" numeric(5,2) NOT NULL
       , PRIMARY KEY ("prd_ix"));

grant all on "min"."df_py_prd" to min_user ; 

CREATE TABLE "min"."tr_py_att"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "att_ix" numeric(18,0) NOT NULL ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "prd_ix" numeric(18,0) NOT NULL ,
                     "reg_att" numeric(5,2) NOT NULL ,
                     "reg_pl" numeric(5,2) NOT NULL ,
                     "reg_cl" numeric(5,2) NOT NULL ,
                     "reg_sl" numeric(5,2) NOT NULL ,
                     "reg_ot" numeric(6,2) NOT NULL ,
                     "reg_ml" numeric(5,2) NOT NULL ,
                     "reg_lwop" numeric(5,2) NOT NULL ,
                     "unauth_abs" numeric(5,2) NOT NULL ,
                     "oth_adj" numeric(6,2) NOT NULL ,
                     "it_ded" numeric(6,2) NOT NULL
              , PRIMARY KEY ("att_ix")
       , FOREIGN KEY "tr_py_att_f1" ("emp_ix"
       ) REFERENCES "min"."df_py_emp"
       ON DELETE  RESTRICT
       , FOREIGN KEY "tr_py_att_f2" ("prd_ix"
       ) REFERENCES "min"."df_py_prd"
       ON DELETE  RESTRICT
       );

 grant all on "min"."tr_py_att" to min_user ; 

//CREATE TABLE "min"."df_fa_post"
//                      ("fapost_ix" numeric(18,0) NOT NULL ,
//                     "module_id" varchar(50) NOT NULL ,
//                     "post_id" varchar(50) NOT NULL ,
//                     "pb_ix" numeric(18,0)  ,
//                     "ac_ix" numeric(18,0)  ,
//                     "print_summary" varchar(50)
//              , PRIMARY KEY ("fapost_ix")
//       , FOREIGN KEY "df_ac" ("ac_ix"
//       ) REFERENCES "min"."df_ac"
//       ON DELETE  RESTRICT
//       , FOREIGN KEY "df_pb" ("pb_ix"
//       ) REFERENCES "min"."df_pb"
//       ON DELETE  RESTRICT
//       );
// 
//CREATE UNIQUE INDEX "df_fa_post unique (module_id,post_id)"
//        ON "min"."df_fa_post"
//        ("module_id" ,
//       "post_id" );
//
// grant all on "min"."df_fa_post" to min_user ; 
//
//
 
CREATE TABLE "min"."tr_py_adv"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "adv_ix" numeric(18,0) NOT NULL ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "adv_dt" date  ,
                     "adv_amt" numeric(12,2)  ,
                     "adv_inst_amt" numeric(12,2) NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "co_ix" numeric(18,0)  ,
                     "site_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "fa_ix" numeric(18,0)  ,
                     "emp_ac_ix" numeric(18,0)  ,
                     "cr_ac_ix" numeric(18,0)  ,
                     "cq_no" varchar(20)  ,
                     "ref_no" varchar(15)
              , PRIMARY KEY ("adv_ix")
       , FOREIGN KEY "df_py_adv_f2" ("codept_ix"
       ) REFERENCES "min"."df_py_codept"
       ON DELETE  RESTRICT
       , FOREIGN KEY "tr_py_adv_f1" ("emp_ix"
       ) REFERENCES "min"."df_py_emp"
       ON DELETE  RESTRICT
       );
 
   grant all on "min"."tr_py_adv" to min_user ;



CREATE TABLE "min"."ti_py_pay"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "pc_ix" numeric(18,0) NOT NULL ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "prd_ix" numeric(18,0) NOT NULL ,
                     "att_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "comp_1_ba" numeric(12,2)  ,
                     "comp_1_amt" numeric(12,2)  ,
                     "comp_1_rate" numeric(12,2)  ,
                     "comp_2_ba" numeric(12,2)  ,
                     "comp_2_rate" numeric(12,2)  ,
                     "comp_2_amt" numeric(12,2)  ,
                     "comp_3_ba" numeric(12,2)  ,
                     "comp_3_rate" numeric(12,2)  ,
                     "comp_3_amt" numeric(12,2)  ,
                     "comp_4_ba" numeric(12,2)  ,
                     "comp_4_rate" numeric(12,2)  ,
                     "comp_4_amt" numeric(12,2)  ,
                     "comp_5_ba" numeric(12,2)  ,
                     "comp_5_rate" numeric(12,2)  ,
                     "comp_5_amt" numeric(12,2)  ,
                     "othrs_ba" numeric(12,2)  ,
                     "othrs_rate" numeric(12,2)  ,
                     "othrs_amt" numeric(12,2)  ,
                     "ptax_ba" numeric(12,2)  ,
                     "ptax_amt" numeric(12,2)  ,
                     "itax_ba" numeric(12,2)  ,
                     "itax_amt" numeric(12,2)  ,
                     "empe_epf_ba" numeric(12,2)  ,
                     "empe_epf_rate" numeric(12,2)  ,
                     "empe_epf_amt" numeric(12,2)  ,
                     "empr_epf_ba" numeric(12,2)  ,
                     "empr_epf_rate" numeric(12,2)  ,
                     "empr_epf_amt" numeric(12,2)  ,
                     "empe_fpf_ba" numeric(12,2)  ,
                     "empe_fpf_rate" numeric(12,2)  ,
                     "empe_fpf_amt" numeric(12,2)  ,
                     "empr_fpf_ba" numeric(12,2)  ,
                     "empr_fpf_rate" numeric(12,2)  ,
                     "empr_fpf_amt" numeric(12,2)  ,
                     "empe_ppf_ba" numeric(12,2)  ,
                     "empe_ppf_rate" numeric(12,2)  ,
                     "empe_ppf_amt" numeric(12,2)  ,
                     "empr_ppf_ba" numeric(12,2)  ,
                     "empr_ppf_rate" numeric(12,2)  ,
                     "empr_ppf_amt" numeric(12,2)  ,
                     "empe_esi_ba" numeric(12,2)  ,
                     "empe_esi_rate" numeric(12,2)  ,
                     "empe_esi_amt" numeric(12,2)  ,
                     "empr_esi_ba" numeric(12,2)  ,
                     "empr_esi_rate" numeric(12,2)  ,
                     "empr_esi_amt" numeric(12,2)  ,
                     "emp_tot_earn" numeric(12,2)  ,
                     "emp_tot_ded" numeric(12,2)  ,
                     "emp_tot_pay" numeric(12,2)  ,
                     "oth_adj" numeric(12,2)  ,
                     "adv_ded" numeric(12,2)  ,
                     "emp_net_pay" numeric(12,2)  ,
                     "mode_of_pay" varchar(10)  ,
                     "cheque_no" varchar(20)  ,
                     "amount" numeric(12,2)  ,
                     "ch_date" date  ,
                     "is_bank_br" varchar(50)  ,
                     "emp_lwf_amt" numeric(12,2)  ,
                     "empr_lwf_amt" numeric(12,2)  ,
                     "fa_ix" numeric(18,0)  ,
                     "pmnt_ac_ix" numeric(18,0)  ,
                     "pb_ix_2" numeric(18,0)  ,
                     "fa_ix_2" numeric(18,0)  ,
                     "pmnt_ac_ix_2" numeric(18,0)  ,
                     "mode_of_pay_2" varchar(10)  ,
                     "cheque_no_2" varchar(20)  ,
                     "amount_2" numeric(12,2)  ,
                     "ch_date_2" date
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
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "advadj_ix" numeric(18,0) NOT NULL ,
                     "emp_ix" numeric(18,0) NOT NULL ,
                     "adv_ix" numeric(18,0) NOT NULL ,
                     "pc_ix" numeric(18,0) NOT NULL ,
                     "prd_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "advadj_dt" date  ,
                     "advadj_amt" numeric(12,2)  ,
                     "co_ix" numeric(18,0)  ,
                     "site_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "fa_ix" numeric(18,0)  ,
                     "emp_ac_ix" numeric(18,0)  ,
                     "dr_ac_ix" numeric(18,0)
              , PRIMARY KEY ("advadj_ix")
       , FOREIGN KEY "df_py_pay_f5" ("codept_ix"
       ) REFERENCES "min"."df_py_codept"
       ON DELETE  RESTRICT
       , FOREIGN KEY "ti_py_advadj_f1" ("emp_ix"
       ) REFERENCES "min"."df_py_emp"
       ON DELETE  RESTRICT
       , FOREIGN KEY "ti_advadj_f4" ("prd_ix"
       ) REFERENCES "min"."df_py_prd"
       ON DELETE  RESTRICT
       , FOREIGN KEY "ti_advadj_f3" ("pc_ix"
       ) REFERENCES "min"."ti_py_pay"
       ON DELETE  RESTRICT
       , FOREIGN KEY "ti_py_advadj_f2" ("adv_ix"
       ) REFERENCES "min"."tr_py_adv"
       ON DELETE  RESTRICT
       );
   grant all on "min"."ti_py_advadj" to min_user ;

CREATE TABLE "min"."ti_py_paysum"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "paysum_ix" numeric(18,0) NOT NULL ,
                     "prd_ix" numeric(18,0) NOT NULL ,
                     "codept_ix" numeric(18,0) NOT NULL ,
                     "epf_adm_chrg_ba" numeric(12,2) NOT NULL ,
                     "epf_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "epf_adm_chrg_amt" numeric(12,2) NOT NULL ,
                     "edli_ba" numeric(12,2) NOT NULL ,
                     "edli_rate" numeric(12,2) NOT NULL ,
                     "edli_rate_amt" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_ba" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_amt" numeric(12,2) NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "comp_1_amt" numeric(12,2)  ,
                     "comp_2_amt" numeric(12,2)  ,
                     "comp_3_amt" numeric(12,2)  ,
                     "comp_4_amt" numeric(12,2)  ,
                     "comp_5_amt" numeric(12,2)  ,
                     "othrs_amt" numeric(12,2)  ,
                     "ptax_amt" numeric(12,2)  ,
                     "itax_amt" numeric(12,2)  ,
                     "empe_epf_amt" numeric(12,2)  ,
                     "empr_epf_amt" numeric(12,2)  ,
                     "empe_fpf_amt" numeric(12,2)  ,
                     "empr_fpf_amt" numeric(12,2)  ,
                     "empe_ppf_amt" numeric(12,2)  ,
                     "empr_ppf_amt" numeric(12,2)  ,
                     "empe_esi_amt" numeric(12,2)  ,
                     "empr_esi_amt" numeric(12,2)  ,
                     "emp_tot_earn" numeric(12,2)  ,
                     "emp_tot_ded" numeric(12,2)  ,
                     "emp_tot_pay" numeric(12,2)  ,
                     "oth_adj" numeric(12,2)  ,
                     "adv_ded" numeric(12,2)  ,
                     "emp_net_pay" numeric(12,2)  ,
                     "emp_lwf_amt" numeric(12,2)  ,
                     "empr_lwf_amt" numeric(12,2)  ,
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
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "paysum_co_ix" numeric(18,0) NOT NULL ,
                     "prd_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "epf_adm_chrg_ba" numeric(12,2) NOT NULL ,
                      "epf_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "epf_adm_chrg_amt" numeric(12,2) NOT NULL ,
                     "edli_ba" numeric(12,2) NOT NULL ,
                     "edli_rate" numeric(12,2) NOT NULL ,
                     "edli_rate_amt" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_ba" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_rate" numeric(12,2) NOT NULL ,
                     "edli_adm_chrg_amt" numeric(12,2) NOT NULL
              , PRIMARY KEY ("paysum_co_ix")
       , FOREIGN KEY "ti_py_paysum_co_f2" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "ti_py_paysum_co_f1" ("prd_ix"
       ) REFERENCES "min"."df_py_prd"
       ON DELETE  RESTRICT
       );

 grant all on "min"."ti_py_paysum_co" to min_user ;
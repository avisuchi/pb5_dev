drop table min.ti_py_paysum ;

drop table min.ti_py_paysum_co ;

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
							"comp_6_amt" numeric(12,2)  ,
                     "comp_7_amt" numeric(12,2)  ,
                     "comp_8_amt" numeric(12,2)  ,
                     "comp_9_amt" numeric(12,2)  ,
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
 

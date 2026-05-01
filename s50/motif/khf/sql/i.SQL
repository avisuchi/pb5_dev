CREATE TABLE "min"."tr_inv"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(15)  ,
                     "min_stat" varchar(15)  ,
                     "inv_ix" bigint NOT NULL ,
                     "co_ix" numeric(20,0) NOT NULL ,
                     "acyear_ix" numeric(20,0) NOT NULL ,
                     "inv_no" varchar(30) NOT NULL ,
                     "inv_dt" date NOT NULL ,
                     "co_no" varchar(30)  ,
                     "chal_ix" bigint  ,
                     "pb_ix" numeric(20,0)  ,
                     "fa_ix" numeric(20,0)  ,
                     "adj_ix" numeric(20,0)  ,
                     "chal_no" varchar(30)  ,
                     "chal_dt" date  ,
                     "lr_no" varchar(30)  ,
                     "lr_dt" date  ,
                     "case_fr_no" varchar(15)  ,
                     "case_to_no" varchar(15)  ,
                     "destination" varchar(100)  ,
                     "transporter" varchar(100)  ,
                     "consignee" varchar(100)  ,
                     "packed_in" varchar(30)  ,
                     "weight" varchar(30)  ,
                     "freight_to_pay" varchar(10)  ,
                     "freight_amt" numeric(14,2)  ,
                     "pty_ix" bigint NOT NULL ,
                     "gross_amt" numeric(12,2)  ,
                     "cd_allowed" varchar(10)  ,
                     "cd_amt" numeric(12,2)  ,
                     "spl_disc_amt" numeric(12,2)  ,
                     "cust_disc" numeric(12,2)  ,
                     "cust_disc_amt" numeric(12,2)  ,
                     "scheme_disc_amt" numeric(12,2)  ,
                     "st_ix" numeric(20,0)  ,
                     "st_rate" numeric(12,2)  ,
                     "st_amt" numeric(12,2)  ,
                     "st_sc_rate" numeric(12,2)  ,
                     "st_sc_amt" numeric(12,2)  ,
                     "ro_amt" numeric(12,2)  ,
                     "net_amt" numeric(12,2) NOT NULL ,
                     "narration" varchar(250)  ,
                     "rtlist_ix" bigint  ,
                     "pkg_chrg" numeric(12,2)  ,
                     "cust_ac_ix" numeric(20,0)  ,
                     "sale_ac_ix" numeric(20,0)  ,
                     "agent_ix" bigint  ,
                     "due_date" date  ,
                     "due_days" numeric(7,2)  ,
                     "adj_amt" numeric(12,2)  ,
                     "permit_no" varchar(20)  ,
                     "remarks" varchar(1000)  ,
                     "disc_ix" bigint  ,
                     "tot_asses_amt" numeric(14,2)  ,
                     "tot_excise_amt" numeric(14,2)  ,
                     "tot_net_sale_amt" numeric(14,2)  ,
                     "gatepass_no" varchar(20)  ,
                     "gatepass_dt" date  ,
                     "rsp_value" numeric(14,2)  ,
                     "excise_cess_amt" numeric(14,2)  ,
                     "tot_duty_paid" numeric(14,2)  ,
                     "heading_no" varchar(50)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ac_ix" ("cust_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "sale_ac_ix" ("sale_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "agent_ix" ("agent_ix"
       ) REFERENCES "min"."df_agent"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "disc_ix" ("disc_ix"
       ) REFERENCES "min"."df_disc"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pty_ix" ("pty_ix"
       ) REFERENCES "min"."df_pty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "rtlist_ix" ("rtlist_ix"
       ) REFERENCES "min"."df_rtlist"
       ON DELETE  RESTRICT
       , FOREIGN KEY "st_ix" ("st_ix"
       ) REFERENCES "min"."df_st"
       ON DELETE  RESTRICT
       , FOREIGN KEY "chal_ix" ("chal_ix"
       ) REFERENCES "min"."tr_chal"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "inv_no"
        ON "min"."tr_inv"
        ("inv_no" ,
       "acyear_ix" );
 
CREATE  INDEX "inv_adj_ix"
        ON "min"."tr_inv"
        ("adj_ix" );
 
insert into "dba".pbcattbl
       (pbt_tnam,
        pbt_ownr,
        pbd_fhgt,
        pbd_fwgt,
        pbd_fitl,
        pbd_funl,
        pbd_fchr,
        pbd_fptc,
        pbd_ffce,
        pbh_fhgt,
        pbh_fwgt,
        pbh_fitl,
        pbh_funl,
        pbh_fchr,
        pbh_fptc,
        pbh_ffce,
        pbl_fhgt,
        pbl_fwgt,
        pbl_fitl,
        pbl_funl,
        pbl_fchr,
        pbl_fptc,
        pbl_ffce,
        pbt_cmnt)
       values
       ('tr_inv',
        'min',
        0,
        0,
        'N',
        'N',
        0,
        0,
        '',
        0,
        0,
        'N',
        'N',
        0,
        0,
        '',
        0,
        0 ,
        'N',
        'N',
        0,
        0,
        '',
        '');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'min_uid',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'min_mid',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'min_stat',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'inv_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'co_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'acyear_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'inv_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'inv_dt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'co_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'chal_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'pb_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'fa_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'adj_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'chal_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'chal_dt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'lr_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'lr_dt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'case_fr_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'case_to_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'destination',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'transporter',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'consignee',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'packed_in',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'weight',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'freight_to_pay',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'freight_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'pty_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'gross_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'cd_allowed',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'cd_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'spl_disc_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'cust_disc',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'cust_disc_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'scheme_disc_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'st_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'st_rate',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'st_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'st_sc_rate',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'st_sc_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'ro_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'net_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'narration',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'rtlist_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'pkg_chrg',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'cust_ac_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'sale_ac_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'agent_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'due_date',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'due_days',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'adj_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'permit_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'remarks',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'disc_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'tot_asses_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'tot_excise_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'tot_net_sale_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'gatepass_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'gatepass_dt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'rsp_value',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'excise_cess_amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'tot_duty_paid',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "dba".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_inv',
       'min',
       'heading_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');

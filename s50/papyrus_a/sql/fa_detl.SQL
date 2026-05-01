CREATE TABLE "min"."tr_fa_detl"
                      ("fa_ix" numeric(18,0) NOT NULL ,
                     "fa_detl_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "drcr" char(1) NOT NULL ,
                     "amt" numeric(15,2) NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "cq_no" varchar(20)  ,
                     "cq_clg_dt" date  ,
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(5,0)  ,
                     "party_ix" numeric(18,0)
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "party_ix" ("party_ix"
       ) REFERENCES "min"."df_party"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
 
insert into "sm".pbcattbl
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
       ('tr_fa_detl',
        'min',
        -10,
        400,
        'N',
        'N',
        0,
        34,
        'Arial',
        -10,
        400,
        'N',
        'N',
        0,
        34,
        'Arial',
        -10,
        400 ,
        'N',
        'N',
        0,
        34,
        'Arial',
        '');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'fa_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'fa_detl_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'ac_ix',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'drcr',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'amt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'narration',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'notes',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'cq_no',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'cq_clg_dt',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'adj_id',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'orig_adj_id',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'print_summary',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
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
        ('tr_fa_detl',
       'min',
       'slno',
       0 ,
       0,
       0 ,
       0 ,
       0 ,
       0 ,
       'N');
 
insert into "sm".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hdr,
        pbc_hpos,
        pbc_jtfy,
        pbc_mask,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('tr_fa_detl',
       'min',
       'party_ix',
       0 ,
        'Party Ix',
       0,
       24 ,
        '[General]',
       0 ,
       65 ,
       421 ,
       'N');

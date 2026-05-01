CREATE TABLE "min"."df_ac"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ac_ix" numeric(18,0) NOT NULL ,
              "ac_cd" varchar(15)  ,
              "ac_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)  ,
              "ac_type" char(10)  ,
              "cost_cent_cd" varchar(15)  ,
              "category" varchar(15)  ,
              "mill_gl_cd" varchar(15)  ,
              "mill_sl_cd" varchar(15)  ,
              "sl_req" varchar(15)
       , PRIMARY KEY ("ac_ix"));
 
CREATE UNIQUE INDEX "ac_cd"
        ON "min"."df_ac"
        ("ac_cd" );
 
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
       ('df_ac',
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
        ('df_ac',
       'min',
       'min_uid',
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
        ('df_ac',
       'min',
       'min_mid',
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
        ('df_ac',
       'min',
       'min_stat',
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
        ('df_ac',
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
        ('df_ac',
       'min',
       'ac_cd',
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
        ('df_ac',
       'min',
       'ac_title',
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
        ('df_ac',
       'min',
       'address',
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
        ('df_ac',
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
        ('df_ac',
       'min',
       'ac_type',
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
        ('df_ac',
       'min',
       'cost_cent_cd',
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
        ('df_ac',
       'min',
       'category',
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
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('df_ac',
       'min',
       'mill_gl_cd',
       0 ,
        'Mill Gl Cd',
       0,
       23 ,
       0 ,
       65 ,
       330 ,
       'N');
 
insert into "sm".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_lpos,
        pbc_hdr,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('df_ac',
       'min',
       'mill_sl_cd',
       0 ,
        'Mill Sl Cd',
       0,
       23 ,
       0 ,
       65 ,
       330 ,
       'N');
 
insert into "sm".pbcatcol
       (pbc_tnam,
        pbc_ownr,
        pbc_cnam,
        pbc_labl,
        pbc_lpos,
        pbc_hdr,
        pbc_hpos,
        pbc_jtfy,
        pbc_case,
        pbc_hght,
        pbc_wdth,
        pbc_bmap)
        values
        ('df_ac',
       'min',
       'sl_req',
        'Sl Req:',
       0 ,
        'Sl Req',
       0,
       23 ,
       0 ,
       65 ,
       330 ,
       'N');

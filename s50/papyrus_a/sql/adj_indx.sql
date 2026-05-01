CREATE  INDEX "bill_aradj_ix"
        ON "min"."tr_cst_bill"
        ("aradj_ix" );
 
CREATE  INDEX "drnt_aradj_ix"
        ON "min"."tr_drnt"
        ("aradj_ix" );
 
CREATE  INDEX "inv_aradj_ix"
        ON "min"."tr_inv"
        ("aradj_ix" );
 
CREATE  INDEX "opbl_aradj_ix"
        ON "min"."tr_opbl"
        ("aradj_ix" );
 
CREATE  INDEX "cst_rcpt_aradj_ix"
        ON "min"."tr_rcpt_cst_detl"
        ("aradj_ix" );
 
CREATE  INDEX "st_rcpt_aradj_ix"
        ON "min"."tr_rcpt_st_detl"
        ("aradj_ix" );

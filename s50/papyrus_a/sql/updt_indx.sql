drop index "inv_aradj_ix";

drop index "cst_rcpt_aradj_ix";

CREATE  INDEX "inv_aradj_ix"
        ON "min"."tr_inv"
        ("aradj_ix" );
 
CREATE  INDEX "cst_rcpt_aradj_ix"
        ON "min"."tr_rcpt_cst_detl"
        ("aradj_ix" );
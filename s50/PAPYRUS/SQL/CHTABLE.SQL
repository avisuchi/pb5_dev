ALTER TABLE "min"."tr_crnt" ADD "aradj_ix" numeric(18,0);

ALTER TABLE "min"."tr_rcpt_detl" ADD "cradj_ix" numeric(18,0),
       ADD "chq_slno" numeric(5,0);

ALTER TABLE "min"."tr_rcpt" ADD "cradj_amt" numeric(13,2),
       ADD "rcpt_amt" numeric(13,2);

ALTER TABLE "min"."tr_drnt" ADD "aradj_ix" numeric(18,0);

ALTER TABLE "min"."tr_pymt" ADD "dradj_amt" numeric(13,2),
       ADD "pymt_amt" numeric(13,2);

ALTER TABLE "min"."tr_pymt_detl" ADD "chq_slno" numeric(5,0),
       ADD "dradj_ix" numeric(18,0);

ALTER TABLE "min"."tr_chal_inv" ADD "bill2_amt" numeric(12,2),
       ADD "matl2_value" numeric(12,2);

ALTER TABLE "min"."tr_chal_inv" ADD "slip_no" varchar(50),
       ADD "slip_dt" date;

update min.tr_chal_inv o  set adj_ix = (select adj_id from min.tr_fa_detl i
		where o.cust_ix = i.ac_ix and o.fa_ix = i.fa_ix);

//drop both crnt & drnt detl table

ALTER TABLE "min"."tr_inchal_st" ADD "wagon_no" varchar(15);

ALTER TABLE "min"."tr_rcpt_st" ADD "stmt_no" varchar(15);

ALTER TABLE "min"."tr_rcpt_cst" ADD "stmt_no" varchar(15);

CREATE TABLE "min"."tr_crnt_detl"
                      ("crno_ix" numeric(18,0) NOT NULL ,
                     "crno_detl_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0) NOT NULL ,
                     "adj_amt" numeric(12,2) NOT NULL
              , PRIMARY KEY ("crno_detl_ix")
       , FOREIGN KEY "crno_ix" ("crno_ix"
       ) REFERENCES "min"."tr_crnt"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_crnt_detl" to min_user;

ALTER TABLE "min"."tr_crnt" DELETE "aradj_ix";

drop view vdf_adjix;

create view vdf_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,inv_no,inv_dt,inv_nett_amt,'1'
		from min.tr_inv
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_st key join tr_rcpt_st_detl
	union all
	select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2'
		from min.tr_drnt
	union all
	select co_ix,cust_ix,aradj_ix,crnt_no||'/'||slno,crnt_dt,adj_amt * -1.0,'5'
		from min.tr_crnt key join tr_crnt_detl
	union all
	select co_ix,cust_ix,aradj_ix,opbl_docno,opbl_docdt,amt ,'0'
		from min.tr_opbl
	
	);

grant all on vdf_adjix to min_user;


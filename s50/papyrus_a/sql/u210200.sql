//changed view for cst bill

drop view min.vdf_cst_adjix;

create view min.vdf_cst_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1'
		from min.tr_cst_bill where doc_type not in ('C','D')
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_cst key join min.tr_rcpt_cst_detl
	);
grant all on min.vdf_cst_adjix to min_user;

//Debit note

//drop table "min"."tr_drnt_2";
 
CREATE TABLE "min"."tr_drnt_2"
                      (
							"min_uid" varchar(50) NOT NULL DEFAULT current user,
							"min_mid" varchar(50)  ,
							"min_stat" varchar(50)  ,
							"drnt_ix" numeric(18,0) NOT NULL ,
							"co_ix" numeric(18,0) not null,			
							"acyear_ix" numeric(18,0) ,
							"drnt_no" varchar(15)  ,
							"drnt_dt" date NOT NULL ,
							"cust_ix" numeric(18,0) NOT NULL ,
							"qlty_ix" numeric(18,0)  ,							
							"no_of_bales" numeric(10,2)  ,
							"no_of_reams" numeric(10,2)  ,
							"tot_wt" numeric(12,2)  ,
							"particulars" varchar(500)  ,
							"amt" numeric(15,2) NOT NULL ,
							"aradj_ix" numeric(18,0) NOT NULL, 
							"godown_ix" numeric(18,0),
							"mill_drnt_type" numeric(5,0)
							, PRIMARY KEY ("drnt_ix")
							, FOREIGN KEY "cust_ix" ("cust_ix"
							) REFERENCES "min"."df_cust"
							ON DELETE  RESTRICT
							, FOREIGN KEY "qlty_ix" ("qlty_ix"
							) REFERENCES "min"."df_qlty"
							ON DELETE  RESTRICT
							, FOREIGN KEY "co_ix" ("co_ix")
							REFERENCES "min"."df_co"
							ON DELETE  RESTRICT							
							, FOREIGN KEY "acyear_ix" ("acyear_ix")
							REFERENCES "min"."df_acyear"
							ON DELETE  RESTRICT);
grant all on "min"."tr_drnt_2" to min_user;

CREATE UNIQUE INDEX "drnt2_no"
        ON "min"."tr_drnt_2"
        ("drnt_no","acyear_ix" ); 


//Receipt for debit note

//drop table "min"."tr_rcpt_drnt";

CREATE TABLE "min"."tr_rcpt_drnt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
                     "rcpt_dt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)	,
		     "st_cst"	  varchar(15),	
				"stmt_no"	  varchar(15),
                     "rcpt_no" varchar(15)
              , PRIMARY KEY ("rcpt_ix")
       , FOREIGN KEY "bankac_ix" ("bankac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT       
       );

grant all on min.tr_rcpt_drnt to min_user;

CREATE UNIQUE INDEX "rcpt_no_drnt"
        ON "min"."tr_rcpt_drnt"
        ("rcpt_no","acyear_ix" ); 
 
//drop table "min"."tr_rcpt_drnt_detl";

CREATE TABLE "min"."tr_rcpt_drnt_detl"
                      ("rcpt_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "rcpt_slno" numeric(5,0) NOT NULL ,
                     "st_dradj_ix" numeric(18,0)  ,
							"cst_dradj_ix" numeric(18,0)  ,
                     "adj_amt" numeric(13,2) NOT NULL,
							"chq_slno" numeric(5,0) 
              , PRIMARY KEY ("rcpt_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_drnt"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_rcpt_drnt_detl" to min_user;

//drop table "min"."tr_rcpt_drnt_chq_detl";

CREATE TABLE "min"."tr_rcpt_drnt_chq_detl"
                      ("chq_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "chq_slno" numeric(5,0) NOT NULL ,
                     "chq_no" varchar(50)  ,
                     "chq_dt" date  ,
                     "drawee_bank" varchar(50)  ,
		     "inst_type" varchar(10)  ,	
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_drnt"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_rcpt_drnt_chq_detl" to min_user;



//view for drnt adjix st

//drop view min.vdf_stdrnt_adjix; 

create view min.vdf_stdrnt_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2'		from min.tr_drnt_2
	union all
	select co_ix,cust_ix,st_dradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_drnt key join min.tr_rcpt_drnt_detl
		where 	min.tr_rcpt_drnt.st_cst = 'S'	
	);

grant all on min.vdf_stdrnt_adjix to min_user;

// View for drnt cst adj

//drop view min.vdf_cstdrnt_adjix; 

create view min.vdf_cstdrnt_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1'
		from min.tr_cst_bill
	where min.tr_cst_bill.doc_type ='D'
	union all
	select co_ix,cust_ix,cst_dradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_drnt key join min.tr_rcpt_drnt_detl
		where min.tr_rcpt_drnt.st_cst = 'C'
	);
grant all on min.vdf_cstdrnt_adjix to min_user;

//drop table min.tr_intt_2
;
create table min.tr_intt_2
( min_uid		varchar(50) NOT NULL DEFAULT current user,
  intt_ix		numeric(18,0) not null,
  slno			numeric(5,0),
  drnt_ix		numeric(18,0),
  inv_ix			numeric(18,0),
  rcpt_detl_ix	numeric(18,0),
  type			char(1), //	C=CashDiscWriteBack, O=OverdueIntt
  rate			numeric(5,2),
  days			numeric(5,0),
  chgbl_amt		numeric(12,2),
  amt				numeric(12,2),
  ro_amt			numeric(4,2),
  primary key	(intt_ix),
  foreign key 	(drnt_ix) references min.tr_drnt_2(drnt_ix),
  foreign key 	(inv_ix) references min.tr_inv(inv_ix),
  foreign key 	(rcpt_detl_ix) references min.tr_rcpt_st_detl(rcpt_detl_ix)
)
;
grant all on min.tr_intt to min_user
;
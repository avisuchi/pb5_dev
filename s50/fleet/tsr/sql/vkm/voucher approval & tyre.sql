// window name w_tr_fa_app_1, w_tr_fa_z_1  
// user right supervisor for payment

drop table "min"."tr_fa_z" ;

CREATE TABLE "min"."tr_fa_z"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "fa_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(15)  ,
                     "fa_date" date NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "acyear_ix" numeric(18,0),
							"org_fa_ix" numeric(18,0)  
              , PRIMARY KEY ("fa_ix")
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "prime_book_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_fa_z" to min_user;
 

drop table "min"."tr_fa_detl_z" ;
 
CREATE TABLE "min"."tr_fa_detl_z"
                      ("fa_ix" numeric(18,0) NOT NULL ,
                     "fa_detl_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "drcr" char(1) NOT NULL ,
                     "amt" numeric(15,2) NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "cq_no" varchar(20)  ,
                     "cq_clg_dt" date  ,
                     "vehicle_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(5,0)
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "vehicle_ix" ("vehicle_ix"
       ) REFERENCES "min"."df_vehicle"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT
       );
 
grant all on "min"."tr_fa_detl" to min_user;



drop table min.tr_fa_app;

create table min.tr_fa_app
( min_uid    	varchar(50)        	,
  min_udt    	date          			,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  fa_ix_z   	numeric(18,0)  		references min.tr_fa_z( fa_ix ),
  fa_ix   	numeric(18,0)  		references min.tr_fa( fa_ix ),
  app		char(1) ,	  
  pay		char(1) ,	
  pay_by	varchar(50),
  pay_dt	date,	
  pay_narr 	varchar(500),
  notes      	varchar(500),  
  primary key 	(fa_ix_z)
)
grant all on min.tr_fa_app to min_user
;

alter table min.tr_fa_z add(pay_due_dt date);

// 07-08-2019

alter table min.tr_fa_app add(  fin_app		char(1) ,	
										  fin_app_by	varchar(50),
										  fin_app_dt	date,	
											fin_narr 	varchar(500),
										  ac_app		char(1) ,	
										  ac_app_by	varchar(50),
										  ac_app_dt	date,
											ac_narr 	varchar(500));	

alter table min.tr_fa_app add(pay_due_dt_rev date);
// job 08/08/2019
drop table "min"."tr_job" ;

CREATE TABLE "min"."tr_job"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
								"min_udt"    date    		default    current date ,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "job_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "job_no" varchar(25) NOT NULL ,
                     "job_dt" date NOT NULL ,
                     "narration" varchar(2000)  ,
                     "vehicle_ix" numeric(18,0)NOT NULL 
              , PRIMARY KEY ("job_ix")
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "vehicle_ix" ("vehicle_ix"
       ) REFERENCES "min"."df_vehicle"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_job" to min_user;

drop table "min"."tr_job_detl" ;

CREATE TABLE "min"."tr_job_detl"
                      ( "job_ix" numeric(18,0) NOT NULL ,
                     "job_detl_ix" numeric(18,0) NOT NULL ,
                     "job_type" varchar(100) NOT NULL ,
                     "job_desc" varchar(2000)  ,
							 "job_start_dt" date  ,
							 "job_exp_cmpl_dt" date  ,
							"job_cmpl_dt" date  ,
							"job_exp_amt" 	numeric(10,2) NOT NULL ,
							"slno" 	numeric(7,0) NOT NULL 
                     
              , PRIMARY KEY ("job_detl_ix")
       , FOREIGN KEY "company_ix" ("job_ix"
       ) REFERENCES "min"."tr_job"
       ON DELETE  RESTRICT
       
       );

grant all on "min"."tr_job_detl" to min_user;
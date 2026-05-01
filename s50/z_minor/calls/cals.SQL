CREATE TABLE "min"."tr_calls"
               ("min_uid" varchar(50)  DEFAULT current user,
              "min_mid" varchar(50)  ,
              "calls_ix" numeric(18,0) NOT NULL ,
              "client" varchar(50) NOT NULL ,
              "caller" varchar(50)  ,
              "item" varchar(15)  ,
              "ref_no" varchar(15)  ,
              "call_dt" date  ,
              "particulars" varchar(2000)  ,
              "status" varchar(8)  ,
              "comments" varchar(2000)  ,
              "comm_dt" date  ,
              "remarks" varchar(1000)  ,
              "assigned" varchar(20)  ,
              "assigned_dt" date  ,
              "completed" varchar(10)  ,
              "comp_dt" date
       , PRIMARY KEY ("calls_ix"));

grant all on "min"."tr_calls" to min_user ;
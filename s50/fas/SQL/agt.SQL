CREATE TABLE "min"."df_agent"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "agent_ix" numeric(20,0) NOT NULL ,
              "agent_cd" varchar(15)  ,
              "agent_title" varchar(50) NOT NULL ,
              "ac_ix" numeric(20,0)  ,
              "attach_yn" varchar(3)  ,
              "agent_type" varchar(3)  ,
              "agent_group" varchar(30)  ,
              "agent_add" varchar(500)  ,
              "pvt_ltd" varchar(3)
       , PRIMARY KEY ("agent_ix"));
 
CREATE  INDEX "idx_agt_type"
        ON "min"."df_agent"
        ("agent_type" );
 
create table min.df_agent_rate_detl
(agent_rate_detl_ix numeric(18,0) NOT NULL ,
 agent_rate_ix numeric(18,0) NOT NULL ,
 slno numeric (7,0),
 matl_categ varchar(30) 
, PRIMARY KEY (agent_rate_detl_ix)
       , FOREIGN KEY agent_rate_ix (agent_rate_ix
       ) REFERENCES min.df_agent_rate
       ON DELETE  RESTRICT);


grant all on min.df_agent_rate_detl to min_user ;
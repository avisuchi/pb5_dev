CREATE TABLE "min"."xf_inviter"
               ("min_uid" varchar(50) default current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "inviter_ix" numeric(20,0)  ,
              "pre_fix" varchar(10)  ,
              "name_prn" varchar(50)  ,
              "personalised" varchar(50)  ,
              "index_on" varchar(50)  ,
              "address" varchar(250)  ,
              "city" varchar(50)  ,
              "country" varchar(50)  ,
              "pin_cd" varchar(50)  ,
              "tel_no_o" varchar(100)  ,
              "tel_no_r" varchar(50)  ,
              "tel_no_m" varchar(50)  ,
              "ref_by" varchar(50)  ,
              "ref_reason" varchar(250)  ,
              "email" varchar(100)  ,
              "fax" varchar(100)  ,
              "state" varchar(100)  ,
              "address_o" varchar(250)  ,
              "defa_add" char(1));

ALTER TABLE "min"."df_inviter" ADD "defa_add" char(1);

////update minsys.min_seq set seq_value = 1000000000;

update min.df_inviter set inviter_ix = 1000000000 + inviter_ix where
inviter_ix <= 700;

commit;
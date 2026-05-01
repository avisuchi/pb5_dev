CREATE TABLE "min"."df_dealer"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"dealer_ix" numeric(18,0) NOT NULL ,
             	"dealer_cd" varchar(15)  ,
             	"dealer_title" varchar(50) NOT NULL ,		
             	"address" varchar(200)  ,
		"comm_rate" numeric(5,2) ,
             	"notes" varchar(500),
		unique	(dealer_cd),
       		PRIMARY KEY ("dealer_ix"));
		
grant all on "min"."df_dealer" to min_user;

ALTER TABLE "min"."df_ac" ADD  "dealer_ix" numeric(18,0);

ALTER TABLE "min"."df_ac" ADD FOREIGN KEY ("dealer_ix") REFERENCES
		"MIN"."DF_DEALER" ON DELETE RESTRICT;

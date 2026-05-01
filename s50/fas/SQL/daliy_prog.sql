drop TABLE "min"."tr_prog" ;
          CREATE TABLE "min"."tr_prog"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "prog_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL , 
                     "contract_ix" numeric(18,0) NOT NULL , 
                     "consignee_ix" numeric(18,0)  ,
                     "destination_ix" numeric(18,0)  ,
                     "hired_vehicle_no" varchar(20)  ,
		     "acyear_ix" numeric(18,0) NOT NULL ,
		     "mill_ix" numeric(18,0)  ,
		     "do_no" varchar(50) NOT NULL ,
	             "do_dt" datetime NOT NULL ,
		     "lot_no"varchar(50)  ,	
		     "do_qnty" numeric(11,3)  NOT NULL ,
	              PRIMARY KEY ("prog_ix")
	, FOREIGN KEY "fk_tr_prog_df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
	, FOREIGN KEY "fk_tr_prog_df_acyear" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk_tr_prog_df_consi" ("consignee_ix"
       ) REFERENCES "min"."df_consignee"
       ON DELETE  RESTRICT
       , FOREIGN KEY "contract_fk" ("contract_ix"
       ) REFERENCES "min"."df_contract"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk_tr_prog_desti" ("destination_ix"
       ) REFERENCES "min"."df_destination"
       ON DELETE  RESTRICT
       , FOREIGN KEY "mill_ix_fk" ("mill_ix"
       ) REFERENCES "min"."df_mill"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "do_no_acyear"
        ON "min"."tr_prog"
        ("do_no" ,
       "acyear_ix" );


grant all on "min"."tr_prog" to min_user ;


drop TABLE "min"."tr_prog_detl" ;
CREATE TABLE "min"."tr_prog_detl"
            ("prog_ix" numeric(18,0) NOT NULL ,
             "prog_detl_ix" numeric(18,0) NOT NULL ,
            "slno" numeric(7,0) NOT NULL ,
		     "lifting_dt" date  ,
		     "lift_qnty" numeric(11,3)  NOT NULL ,
		     "bal_qnty" numeric(11,3)  NOT NULL ,
		     "short_qnty" numeric(11,3)  NOT NULL ,
		     "reason" varchar(50)  ,
		     "remarks" varchar(500)  ,

            PRIMARY KEY ("prog_detl_ix")
       , FOREIGN KEY "fk_tr_prog" ("prog_ix") REFERENCES "min"."tr_prog"
       ON DELETE  RESTRICT)
     ;
 
CREATE  INDEX "idx_lifting_dt"
        ON "min"."tr_prog_detl"
        ("lifting_dt" );

 grant all on "min"."tr_prog_detl" to min_user ;

drop TABLE "min"."tr_placement" ;
          CREATE TABLE "min"."tr_placement"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "placement_ix" numeric(18,0) NOT NULL ,
                     "prog_ix" numeric(18,0) NOT NULL ,
	             		"pl_dt" date NOT NULL ,
	              PRIMARY KEY ("placement_ix")
       , FOREIGN KEY "prog_ix_fk" ("prog_ix"
       ) REFERENCES "min"."tr_prog"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "prog_ix"
        ON "min"."tr_placement"
        ("prog_ix" );

grant all on "min"."tr_placement" to min_user ;



drop TABLE "min"."tr_placement_detl" ;
CREATE TABLE "min"."tr_placement_detl"
            ("placement_detl_ix" numeric(18,0) NOT NULL ,
             "placement_ix" numeric(18,0) NOT NULL ,
				 "agent_ix" numeric(18,0)  ,
            "slno" numeric(7,0) NOT NULL ,
		     	"veh_no" varchar(20) ,
				"vehicle_ix" numeric(18,0)  ,
   		    "qnty" varchar(20) ,
				 "actual_qnty" numeric(11,3)  NOT NULL ,
		    PRIMARY KEY ("placement_detl_ix")
       , FOREIGN KEY "fk_tr_placement" ("placement_ix") REFERENCES "min"."tr_placement"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk_df_agent" ("agent_ix") REFERENCES "min"."df_agent"
       ON DELETE  RESTRICT)  ;

 
 
 grant all on "min"."tr_placement_detl" to min_user ;


drop TABLE "min"."df_lot_bs" ;
          CREATE TABLE "min"."df_lot_bs"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "lot_bs_ix" numeric(18,0) NOT NULL ,
							"lot_no" varchar(50)not null,
							"fr_dt" date not null,
							"to_dt" date not null,
							"monthly_vol" 	numeric(10,2) NOT NULL ,	
							"bs_per" numeric(10,2) NOT NULL, 	
		       PRIMARY KEY ("lot_bs_ix"));
      
 
CREATE UNIQUE INDEX "bs_dt"
        ON "min"."df_lot_bs"
        ("lot_no","fr_dt","to_dt" );

grant all on "min"."df_lot_bs" to min_user ;
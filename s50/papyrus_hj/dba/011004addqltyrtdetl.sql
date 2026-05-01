alter table min.df_cust_group add(cust_group_cd varchar(10));
CREATE UNIQUE INDEX "cust_cd_ui"
        ON "min"."df_cust_group"
        ("cust_group_cd" );

drop  TABLE "min"."df_qlty_detl" ;
CREATE TABLE "min"."df_qlty_detl"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "qlty_detl_ix" numeric(18,0) NOT NULL ,
							"cust_group_ix" numeric(18,0) NOT NULL ,
                     "qlty_ix" numeric(18,0) NOT NULL ,
                     "qlty_cd" varchar(15) NOT NULL ,
                     "qlty_title" varchar(50) NOT NULL ,
                     "qlty_gsm" numeric(6,0) NOT NULL ,
                     "qlty_size1" numeric(8,2)  ,
                     "qlty_size2" numeric(8,2)  ,
                     "qlty_ream_wt" numeric(10,3)  ,
                     "qlty_net_wt" numeric(10,3)  ,
                     "pkg_matl_wt" numeric(10,3)  ,
                     "rls_sheet" varchar(15)  ,
                     "qlty_mill_code" varchar(15)  ,
                     "qlty_group_ix" numeric(18,0)  ,
                     "qlty_excise_tarriff_heading" varchar(50) NOT NULL ,
                     "qlty_rate_pmt" numeric(12,2) NOT NULL ,
                     "qlty_special_discount_pmt" numeric(12,2) NOT NULL ,
                     "qlty_excise_rate" numeric(12,2) NOT NULL ,
                     "qlty_excise_cess_rate" numeric(12,3) NOT NULL ,
                     "no_of_sheet" numeric(18,0)  ,
                     "add_disc_pmt" numeric(14,2) NOT NULL ,
                     "tare_wt" numeric(12,3) NOT NULL ,
                     "add_pack_rate_pmt" numeric(12,2)  NOT NULL,
                     "trade_disc_pmt" numeric(12,2)  NOT NULL,
                     "proc_yn" varchar(10)  ,
                     "unconv_flg" varchar(15)  ,
                     "qlty_cessoned" numeric(12,2) 
             , PRIMARY KEY ("qlty_detl_ix")
             , FOREIGN KEY "qlty_group_ix" ("qlty_group_ix")
			      REFERENCES "min"."df_qlty_group"
					ON DELETE  RESTRICT
				, 	FOREIGN KEY "qlty_ix" ("qlty_ix")
			      REFERENCES "min"."df_qlty"
					ON DELETE  RESTRICT
				, 	FOREIGN KEY "cust_group_ix" ("cust_group_ix")
			      REFERENCES "min"."df_cust_group"
			      ON DELETE  RESTRICT	 	
       );
  
CREATE UNIQUE INDEX "qlty_cust_grp"
        ON "min"."df_qlty_detl"
        ("qlty_ix" ,
       "cust_group_ix" );

alter table min.tr_inv add (cust_group_ix numeric (18,0));


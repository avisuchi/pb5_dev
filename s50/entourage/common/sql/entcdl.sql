
CREATE TABLE "min"."df_holi"
               ("holi_ix" numeric(18,0) NOT NULL ,
              "holi_date" date NOT NULL ,
              "holi_detl" varchar(200) NOT NULL
       , PRIMARY KEY ("holi_ix"));


CREATE TABLE "min"."df_item_group"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "item_group_ix" numeric(18,0) NOT NULL ,
              "item_group_cd" varchar(15)  ,
              "item_group_title" varchar(50) NOT NULL
       , PRIMARY KEY ("item_group_ix"));

 
CREATE TABLE "min"."df_server"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "server_ix" numeric(18,0) NOT NULL ,
              "server_cd" varchar(15) NOT NULL ,
              "server_title" varchar(50)  ,
              "emp_ix" numeric(18,0)  ,
              "notes" varchar(500),
					pos_ix numeric(18,0),
        PRIMARY KEY ("server_ix"),
	foreign key pos_ix(pos_ix) references min.df_pos
	);
 
CREATE UNIQUE INDEX "df_server unique (server_cd)"
        ON "min"."df_server"
        ("server_cd" );
 

 
CREATE TABLE "min"."df_session"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "session_ix" numeric(18,0) NOT NULL ,
              "session_cd" varchar(15) NOT NULL ,
              "session_title" varchar(50)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("session_ix"));
 
CREATE UNIQUE INDEX "df_session unique (session_cd)"
        ON "min"."df_session"
        ("session_cd" );
 

 
CREATE TABLE "min"."df_stax"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "stax_ix" numeric(18,0) NOT NULL ,
              "stax_cd" varchar(15) NOT NULL ,
              "stax_title" varchar(50)  ,
              "stax_rate" numeric(5,2)  ,
              "surch_rate" numeric(5,2)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("stax_ix"));
 
CREATE UNIQUE INDEX "df_stax unique (stax_cd)"
        ON "min"."df_stax"
        ("stax_cd" );
 
CREATE TABLE "min"."df_item_category"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "item_cat_ix" numeric(18,0) NOT NULL ,
              "item_cat_cd" varchar(15) NOT NULL ,
              "item_cat_title" varchar(50)  ,
              "notes" varchar(500),
					cgtype_ix numeric(18,0) , 
				PRIMARY KEY ("item_cat_ix"),
			FOREIGN KEY cgtype_ix (cgtype_ix) 
			REFERENCES min.df_cgtype 
			ON DELETE  RESTRICT
			);
			 
 
CREATE UNIQUE INDEX "df_item_category unique (item_cat_cd)"
        ON "min"."df_item_category"
        ("item_cat_cd" );
 
 
CREATE TABLE "min"."df_kitchen"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "kitchen_ix" numeric(18,0) NOT NULL ,
              "kitchen_cd" varchar(15) NOT NULL ,
              "kitchen_title" varchar(50)  ,
              "notes" varchar(500),
					hotel_ix numeric(18,0),
					cost_ix 		numeric(18,0),	
					item_type 	varchar(10),
         PRIMARY KEY ("kitchen_ix"),
			FOREIGN KEY hotel_ix (hotel_ix) 
			REFERENCES min.df_hotel, 
 			foreign key cost_ix(cost_ix) references min.df_cost
 );
 
CREATE UNIQUE INDEX "df_kitchen unique (kitchen_cd)"
        ON "min"."df_kitchen"
        ("kitchen_cd" );
 

 
CREATE TABLE "min"."df_ltax"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ltax_ix" numeric(18,0) NOT NULL ,
              "ltax_cd" varchar(15) NOT NULL ,
              "ltax_title" varchar(50)  ,
              "ltax_rate" numeric(5,2)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("ltax_ix"));
 
CREATE UNIQUE INDEX "df_ltax unique (ltax_cd)"
        ON "min"."df_ltax"
        ("ltax_cd" );
 

CREATE TABLE "min"."df_budgeted_sales"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "budget_sales_ix" numeric(18,0) NOT NULL ,
              "budget_sales_title" varchar(50)  ,
              "rest_sec_ix" numeric(18,0) NOT NULL ,
              "amount" numeric(13,2) NOT NULL ,
              "fr_date" date  ,
              "to_date" date  ,
              "notes" varchar(500)
       , PRIMARY KEY ("budget_sales_ix"));
 

 
CREATE TABLE "min"."df_guest"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "guest_ix" numeric(18,0) NOT NULL ,
              "guest_name" varchar(50)  ,
              "guest_surname" varchar(50)  ,
              "spouse_name" varchar(100)  ,
              "resi_addr" varchar(200)  ,
              "resi_phone" varchar(10)  ,
              "mobile_phone" varchar(20)  ,
              "office_addr" varchar(200)  ,
              "office_phone" varchar(10)  ,
              "office_fax" varchar(20)  ,
              "designation" varchar(50)  ,
              "credit_cards" varchar(100)  ,
              "club_mem" varchar(100)  ,
              "guest_dt_birth" date  ,
              "spouse_dt_birth" date  ,
              "annivrsry_date" date  ,
              "no_of_child" numeric(3,0)  ,
              "privl_card_no" varchar(20)  ,
              "privl_card_date" date  ,
              "disc_rate" numeric(5,2)  ,
              "notes" varchar(500),
					rtlist_ix numeric(18,0),
					room_disc_perc numeric(6,2),
					room_svchg_perc numeric(6,2),
       PRIMARY KEY ("guest_ix"),
		 foreign key ( rtlist_ix ) references min.df_rtlist( rtlist_ix ) 
);

 
CREATE TABLE "min"."df_inv_item"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "item_ix" numeric(18,0) NOT NULL ,
                     "item_cd" varchar(15) NOT NULL ,
                     "item_title" varchar(50)  ,
                     "item_alter_title" varchar(50)  ,
                     "item_cat_ix" numeric(18,0)  ,
                     "stax_ix" numeric(18,0)  ,
                     "ltax_ix" numeric(18,0)  ,
                     "kitchen_ix" numeric(18,0)  ,
                     "disc_yn" varchar(3)  ,
                     "notes" varchar(500) ,
							item_type varchar(10),
							shortcut_cd			varchar(20)
              , PRIMARY KEY ("item_ix")
       , FOREIGN KEY "item_category_ix" ("item_cat_ix"
       ) REFERENCES "min"."df_item_category"
       ON DELETE  RESTRICT
       , FOREIGN KEY "kitchen_ix" ("kitchen_ix"
       ) REFERENCES "min"."df_kitchen"
       ON DELETE  RESTRICT
       , FOREIGN KEY "luxary_chrg_ix" ("ltax_ix"
       ) REFERENCES "min"."df_ltax"
       ON DELETE  RESTRICT
       , FOREIGN KEY "sales_tax_ix" ("stax_ix"
       ) REFERENCES "min"."df_stax"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_inv_item unique (item_cd)"
        ON "min"."df_inv_item"
        ("item_cd" );
 
create table min.df_inv_item_detl
(
 inv_item_ix		numeric(18,0),
 inv_item_detl_ix numeric(18,0),
 slno					numeric(5,0),
 comp_slno			numeric(5,0), 
 raw_item_ix		numeric(18,0),
 raw_qnty			numeric(11,4),
 post_flg			char(1),
 notes				varchar(500),
 primary key (inv_item_detl_ix),
 foreign key (inv_item_ix) references min.df_inv_item(item_ix),
 foreign key (raw_item_ix) references min.df_item(item_ix)
)
;

create table min.df_inv_item_pos
(
 inv_item_ix		numeric(18,0),
 inv_item_pos_ix numeric(18,0),
 hotel_ix			numeric(18,0),
 pos_ix				numeric(18,0),
 stax_ix				numeric(18,0),
 ltax_ix				numeric(18,0),
 kitchen_ix			numeric(18,0),
 disc_yn				char(1),
 primary key (inv_item_pos_ix),
 foreign key (inv_item_ix) references min.df_inv_item(item_ix),
 foreign key (hotel_ix) references min.df_hotel(hotel_ix),
 foreign key (pos_ix) references min.df_pos(pos_ix),
 foreign key (stax_ix) references min.df_stax(stax_ix),
 foreign key (ltax_ix) references min.df_ltax(ltax_ix),
 foreign key (kitchen_ix) references min.df_kitchen(kitchen_ix)
)
;
create unique index df_inv_item_pos_i1 on min.df_inv_item_pos(hotel_ix, pos_ix, inv_item_ix)
;
 
CREATE TABLE "min"."df_item_rate"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "rate_ix" numeric(18,0) NOT NULL ,
                     "item_ix" numeric(18,0)  ,
                     "rate_qnty" numeric(9,2)  ,
                     "rate_addl_title" varchar(50)  ,
                     "item_rate" numeric(10,2)  ,
                     "rate_date" date  ,
                     "costing_rate" numeric(5,2)  ,
                     "costing_amt" numeric(13,2)  ,
                     "rate_uom" varchar(50)  ,
                     "notes" varchar(500),
							pos_ix		numeric(18,0),
							hotel_ix		numeric(18,0),
               PRIMARY KEY ("rate_ix"),
			 foreign key pos_ix(pos_ix) references min.df_pos(pos_ix),
			 foreign key hotel_ix(hotel_ix) references min.df_hotel(hotel_ix),
     		 FOREIGN KEY "inv_item_ix" ("item_ix"
       ) REFERENCES "min"."df_inv_item"
       ON DELETE  RESTRICT
       );
 

 
 
CREATE TABLE "min"."df_nc_kot_group"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "group_ix" numeric(18,0) NOT NULL ,
              "group_cd" varchar(15) NOT NULL ,
              "group_title" varchar(50)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("group_ix"));
 
CREATE UNIQUE INDEX "df_nc_kot_group unique (group_cd)"
        ON "min"."df_nc_kot_group"
        ("group_cd" );
 

 
//CREATE TABLE "min"."df_pay_mode"
//               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
//              "min_mid" varchar(50)  ,
//              "min_stat" varchar(50)  ,
//              "pay_mode_ix" numeric(18,0) NOT NULL ,
//              "pay_mode_cd" varchar(15) NOT NULL ,
//              "pay_mode_title" varchar(50)  ,
//              "pay_mode_type" varchar(50)  ,
//              "ac_ix" numeric(18,0)  ,
//              "notes" varchar(500)
//       , PRIMARY KEY ("pay_mode_ix"));
// 
//CREATE UNIQUE INDEX "df_pay_mode unique (pay_mode_cd)"
//        ON "min"."df_pay_mode"
//        ("pay_mode_cd" );
 

 
//CREATE TABLE "min"."df_rest_sec"
//               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
//              "min_mid" varchar(50)  ,
//              "min_stat" varchar(50)  ,
//              "rest_sec_ix" numeric(18,0) NOT NULL ,
//              "rest_sec_cd" varchar(15) NOT NULL ,
//              "rest_sec_title" varchar(50)  ,
//              "notes" varchar(500)
//       , PRIMARY KEY ("rest_sec_ix"));
// 
//CREATE UNIQUE INDEX "df_rest_sec unique (rest_sec_cd)"
//        ON "min"."df_rest_sec"
//        ("rest_sec_cd" );
// 

 

 
CREATE TABLE "min"."df_table"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "table_ix" numeric(18,0) NOT NULL ,
                     "table_cd" varchar(15) NOT NULL ,
                     "max_person" numeric(5,2)  ,
                     "rest_sec_ix" numeric(18,0)  ,
                     "server_ix" numeric(18,0)  ,
                     "notes" varchar(500),
							quick_mode					char(1),
							min_person	numeric(5,0),				
               PRIMARY KEY ("table_ix")
       , FOREIGN KEY "restaurant_sec_ix" ("rest_sec_ix"
       ) REFERENCES "min"."df_pos"
       ON DELETE  RESTRICT
       , FOREIGN KEY "server_ix" ("server_ix"
       ) REFERENCES "min"."df_server"
       ON DELETE  RESTRICT
       );
CREATE UNIQUE INDEX rest_table_cd ON min.df_table
        (rest_sec_ix ,
         table_cd) ; 
 
CREATE TABLE "min"."tmp_bill"
        ("kot_ix" numeric(18,0)  ,
       "kot_no" varchar(50)  ,
       "kot_date" date  ,
       "session_ix" numeric(18,0)  ,
       "table_ix" numeric(18,0)  ,
       "slno" numeric(18,0)  ,
       "user_ix" numeric(18,0)  ,
       "item_ix" numeric(18,0)  ,
       "item_qnty" numeric(9,2)  ,
       "rate_ix" numeric(18,0)  ,
       "item_rate" numeric(9,2)  ,
       "item_amt" numeric(13,2)  ,
       "disc_rate" numeric(5,2)  ,
       "disc_amt" numeric(13,2)  ,
       "stax_ix" numeric(18,0)  ,
       "stax_rate" numeric(5,2)  ,
       "stax_amt" numeric(13,2)  ,
       "surch_rate" numeric(5,2)  ,
       "surch_amt" numeric(13,2)  ,
       "ltax_ix" numeric(18,0)  ,
       "ltax_rate" numeric(5,2)  ,
       "ltax_amt" numeric(13,2)  ,
       "item_net_amt" numeric(13,2),
			comp_slno		numeric(5,0),
			cgtype_ix		numeric(18,0),
			kitchen_ix		numeric(18,0),
			disc_yn char(1));
 

 
CREATE TABLE "min"."tmp_split_bill"
               ("bill_detl_ix" numeric(18,0) NOT NULL ,
              "bill_ix" numeric(18,0) NOT NULL ,
              "user_ix" numeric(18,0) NOT NULL ,
              "item_slno" numeric(18,0) NOT NULL ,
              "item_ix" numeric(18,0)  ,
              "item_qnty" numeric(9,2)  ,
              "rate_ix" numeric(18,0)  ,
              "item_rate" numeric(9,2)  ,
              "item_amt" numeric(13,2)  ,
              "disc_rate" numeric(5,2)  ,
              "disc_amt" numeric(13,2)  ,
              "stax_ix" numeric(18,0)  ,
              "stax_rate" numeric(5,2)  ,
              "stax_amt" numeric(13,2)  ,
              "surch_rate" numeric(5,2)  ,
              "surch_amt" numeric(13,2)  ,
              "ltax_ix" numeric(18,0)  ,
              "ltax_rate" numeric(5,2)  ,
              "ltax_amt" numeric(13,2)  ,
              "item_net_amt" numeric(13,2)  ,
              "slno" numeric(18,0)
       , PRIMARY KEY ("bill_detl_ix"));
 

 
CREATE TABLE "min"."tr_bill"
 (	"min_uid" varchar(50) NOT NULL DEFAULT current user,
						   "min_mid" varchar(50)  ,
						   "min_stat" varchar(50)  ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "bill_no" varchar(15) ,
                     "bill_date" date NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "guest_ix" numeric(18,0)  ,
                     "session_ix" numeric(18,0) NOT NULL ,
                     "table_ix" numeric(18,0) NOT NULL ,
                     "server_ix" numeric(18,0)  ,
                     "pay_mode_ix" numeric(18,0)  ,
                     "bill_gross_amt" numeric(13,2)  ,
                     "bill_disc_amt" numeric(13,2)  ,
                     "bill_stax_amt" numeric(13,2)  ,
                     "bill_surch_amt" numeric(13,2)  ,
                     "bill_ltax_amt" numeric(13,2)  ,
                     "bill_amount" numeric(13,2)  ,
                     "bill_tips_amt" numeric(13,2)  ,
                     "bill_othr_amt" numeric(13,2)  ,
                     "bill_net_amt" numeric(13,2)  ,
                     "bill_net_amt_recvd" numeric(13,2)  ,
                     "bill_disc_reason" varchar(100)  ,
                     "bill_narr" varchar(200)  ,
                     "notes" varchar(500)  ,
                     "ac_ix" numeric(18,0)  ,
                     "tax_exempt_yn" varchar(15)  ,
                     "bill_disc_rate" numeric(5,2)  ,
                     "no_of_person" numeric(5,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)  ,
                     "bill_rnd_amt" numeric(3,2),
                     "os_bill_auth_by" varchar(50),
							split_flg			char(1) ,
							hguest_ix numeric(18,0),
							taxexm_ix numeric(18,0),
							item_type varchar(10),
							hotel_ix	numeric(18,0),
							plan_amt				numeric(12,2),
							min_udt datetime default timestamp,
							coupon_amt numeric(12,2),
							bill_chrg_amt numeric(12,2),
							meal_ix				numeric(18,0),
							bill_no_2 			numeric(12,0),
	foreign key hotel_ix(hotel_ix) references min.df_hotel
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "guest_ix" ("guest_ix"
       ) REFERENCES "min"."df_guest"
       ON DELETE  RESTRICT
       , FOREIGN KEY "payment_mode_ix" ("pay_mode_ix"
       ) REFERENCES "min"."df_cgpost"
       ON DELETE  RESTRICT
       , FOREIGN KEY "server_ix" ("server_ix"
       ) REFERENCES "min"."df_server"
       ON DELETE  RESTRICT
       , FOREIGN KEY "session_ix" ("session_ix"
       ) REFERENCES "min"."df_session"
       ON DELETE  RESTRICT
       , FOREIGN KEY "table_ix" ("table_ix"
       ) REFERENCES "min"."df_table"
       ON DELETE  RESTRICT,
			FOREIGN KEY hguest_ix (hguest_ix) 
			REFERENCES min.tr_hguest 
			ON DELETE  RESTRICT,
		foreign key taxexm_ix(taxexm_ix) references min.df_taxexm
       );
 
create index tr_bill_i1 on min.tr_bill(bill_date);

create index tr_bill_i2 on min.tr_bill( bill_no );
 
CREATE TABLE "min"."tr_bill_detl"
                      ("bill_detl_ix" numeric(18,0) NOT NULL ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "bill_item_slno" numeric(18,0) NOT NULL ,
                     "item_ix" numeric(18,0)  ,
                     "item_qnty" numeric(9,2)  ,
                     "rate_ix" numeric(18,0)  ,
                     "item_rate" numeric(9,2)  ,
                     "item_amt" numeric(13,2)  ,
                     "disc_rate" numeric(5,2)  ,
                     "disc_amt" numeric(13,2)  ,
                     "stax_ix" numeric(18,0)  ,
                     "stax_rate" numeric(5,2)  ,
                     "stax_amt" numeric(13,2)  ,
                     "surch_rate" numeric(5,2)  ,
                     "surch_amt" numeric(13,2)  ,
                     "ltax_ix" numeric(18,0)  ,
                     "ltax_rate" numeric(5,2)  ,
                     "ltax_amt" numeric(13,2)  ,
                     "item_net_amt" numeric(13,2),
							comp_slno		numeric(5,0),
							cgtype_ix		numeric(18,0),
							kitchen_ix		numeric(18,0),
              , PRIMARY KEY ("bill_detl_ix")
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_inv_item"
       ON DELETE  RESTRICT
       , FOREIGN KEY "item_rate_ix" ("rate_ix"
       ) REFERENCES "min"."df_item_rate"
       ON DELETE  RESTRICT
       , FOREIGN KEY "luxary_chrg_ix" ("ltax_ix"
       ) REFERENCES "min"."df_ltax"
       ON DELETE  RESTRICT
       , FOREIGN KEY "sales_tax_ix" ("stax_ix"
       ) REFERENCES "min"."df_stax"
       ON DELETE  RESTRICT,
		foreign key bill_ix(bill_ix) references min.tr_bill,
		foreign key kitchen_ix(kitchen_ix) refgerences min.df_kitchen
);


 
CREATE TABLE "min"."tr_billed_kot"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "kot_ix" numeric(18,0) NOT NULL ,
                     "kot_no" varchar(50) NOT NULL ,
                     "kot_date" date NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "session_ix" numeric(18,0) NOT NULL ,
                     "guest_ix" numeric(18,0)  ,
                     "table_ix" numeric(18,0) NOT NULL ,
                     "server_ix" numeric(18,0)  ,
                     "kot_datetime" timestamp  ,
                     "bill_ix" numeric(18,0)  ,
                     "kot_narr" varchar(200)  ,
                     "notes" varchar(500)  ,
                     "nc_kot" varchar(3)  ,
                     "group_ix" numeric(18,0),
							"item_type" varchar(10),
							hotel_ix	numeric(18,0),
              PRIMARY KEY ("kot_ix"),
	foreign key hotel_ix(hotel_ix) references min.df_hotel
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "guest_ix" ("guest_ix"
       ) REFERENCES "min"."df_guest"
       ON DELETE  RESTRICT
       , FOREIGN KEY "server_ix" ("server_ix"
       ) REFERENCES "min"."df_server"
       ON DELETE  RESTRICT
       , FOREIGN KEY "session_ix" ("session_ix"
       ) REFERENCES "min"."df_session"
       ON DELETE  RESTRICT
       , FOREIGN KEY "table_ix" ("table_ix"
       ) REFERENCES "min"."df_table"
       ON DELETE  RESTRICT
       );
 
create index tr_billed_kot_i1 on min.tr_billed_kot(bill_ix);
create index tr_billed_kot_i2 on min.tr_billed_kot(kot_date);

 
CREATE TABLE "min"."tr_billed_kot_detl"
                      ("kot_detl_ix" numeric(18,0) NOT NULL ,
                     "kot_ix" numeric(18,0) NOT NULL ,
                     "kot_item_slno" numeric(18,0) NOT NULL ,
                     "item_ix" numeric(18,0)  ,
                     "item_qnty" numeric(9,2)  ,
                     "spl_instruc" varchar(100)  ,
                     "rate_ix" numeric(18,0)  ,
                     "item_status" varchar(3),
							comp_slno		numeric(5,0),
							kitchen_ix		numeric(18,0),
               PRIMARY KEY ("kot_detl_ix")
       , FOREIGN KEY "inv_item_ix" ("item_ix"
       ) REFERENCES "min"."df_inv_item"
       ON DELETE  RESTRICT
       , FOREIGN KEY "kot_ix" ("kot_ix"
       ) REFERENCES "min"."tr_billed_kot"
       ON DELETE  RESTRICT,
		foreign key kitchen_ix(kitchen_ix) references min.df_kitchen
       );
 

 
CREATE TABLE "min"."tr_unbilled_kot"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "kot_ix" numeric(18,0) NOT NULL ,
                     "kot_no" varchar(50) NOT NULL ,
                     "kot_date" date NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "session_ix" numeric(18,0) NOT NULL ,
                     "guest_ix" numeric(18,0)  ,
                     "table_ix" numeric(18,0) NOT NULL ,
                     "server_ix" numeric(18,0)  ,
                     "kot_datetime" timestamp  ,
                     "bill_ix" numeric(18,0)  ,
                     "kot_narr" varchar(200)  ,
                     "notes" varchar(500)  ,
                     "nc_kot" varchar(3)  ,
                     "group_ix" numeric(18,0),
							"item_type" varchar(10),
							hotel_ix	numeric(18,0),
              PRIMARY KEY ("kot_ix"),
	foreign key hotel_ix(hotel_ix) references min.df_hotel
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "guest_ix" ("guest_ix"
       ) REFERENCES "min"."df_guest"
       ON DELETE  RESTRICT
       , FOREIGN KEY "server_ix" ("server_ix"
       ) REFERENCES "min"."df_server"
       ON DELETE  RESTRICT
       , FOREIGN KEY "session_ix" ("session_ix"
       ) REFERENCES "min"."df_session"
       ON DELETE  RESTRICT
       , FOREIGN KEY "table_ix" ("table_ix"
       ) REFERENCES "min"."df_table"
       ON DELETE  RESTRICT
       );
 
create index tr_unbilled_kot_i1 on min.tr_unbilled_kot(bill_ix);
create index tr_unbilled_kot_i2 on min.tr_unbilled_kot(kot_date);

 
CREATE TABLE "min"."tr_unbilled_kot_detl"
                      ("kot_detl_ix" numeric(18,0) NOT NULL ,
                     "kot_ix" numeric(18,0) NOT NULL ,
                     "kot_item_slno" numeric(18,0) NOT NULL ,
                     "item_ix" numeric(18,0)  ,
                     "item_qnty" numeric(9,2)  ,
                     "spl_instruc" varchar(100)  ,
                     "rate_ix" numeric(18,0)  ,
                     "item_status" varchar(3),
							comp_slno		numeric(5,0),
							kitchen_ix		numeric(18,0),
               PRIMARY KEY ("kot_detl_ix")
       , FOREIGN KEY "inv_item_ix" ("item_ix"
       ) REFERENCES "min"."df_inv_item"
       ON DELETE  RESTRICT
       , FOREIGN KEY "kot_ix" ("kot_ix"
       ) REFERENCES "min"."tr_unbilled_kot"
       ON DELETE  RESTRICT,
		foreign key kitchen_ix(kitchen_ix) references min.df_kitchen
       );
 

 
CREATE TABLE "min"."tr_void_bill"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "bill_no" varchar(15)  ,
                     "bill_date" date NOT NULL ,
                     "co_ix" numeric(18,0)  ,
                     "guest_ix" numeric(18,0)  ,
                     "session_ix" numeric(18,0) NOT NULL ,
                     "table_ix" numeric(18,0) NOT NULL ,
                     "server_ix" numeric(18,0)  ,
                     "pay_mode_ix" numeric(18,0)  ,
                     "bill_gross_amt" numeric(13,2)  ,
                     "bill_disc_amt" numeric(13,2)  ,
                     "bill_stax_amt" numeric(13,2)  ,
                     "bill_surch_amt" numeric(13,2)  ,
                     "bill_ltax_amt" numeric(13,2)  ,
                     "bill_amount" numeric(13,2)  ,
                     "bill_tips_amt" numeric(13,2)  ,
                     "bill_othr_amt" numeric(13,2)  ,
                     "bill_net_amt" numeric(13,2)  ,
                     "bill_net_amt_recvd" numeric(13,2)  ,
                     "bill_disc_reason" varchar(100)  ,
                     "bill_narr" varchar(200)  ,
                     "notes" varchar(500)  ,
                     "ac_ix" numeric(18,0)  ,
                     "tax_exempt_yn" varchar(15)  ,
                     "bill_disc_rate" numeric(5,2)  ,
                     "no_of_person" numeric(5,0)  ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)  ,
                     "bill_rnd_amt" numeric(3,2),
                     "os_bill_auth_by" varchar(50) ,
							split_flg			char(1),
						hguest_ix numeric(18,0),
						taxexm_ix numeric(18,0),
							item_type varchar(10),
							hotel_ix	numeric(18,0),
							plan_amt				numeric(12,2),
							min_udt datetime default timestamp,
							coupon_amt numeric(12,2),
							bill_chrg_amt numeric(12,2),
							meal_ix				numeric(18,0),
							bill_no_2 			numeric(12,0),
              PRIMARY KEY ("bill_ix"),
	foreign key hotel_ix(hotel_ix) references min.df_hotel
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "guest_ix" ("guest_ix"
       ) REFERENCES "min"."df_guest"
       ON DELETE  RESTRICT
       , FOREIGN KEY "server_ix" ("server_ix"
       ) REFERENCES "min"."df_server"
       ON DELETE  RESTRICT
       , FOREIGN KEY "session_ix" ("session_ix"
       ) REFERENCES "min"."df_session"
       ON DELETE  RESTRICT
       , FOREIGN KEY "table_ix" ("table_ix"
       ) REFERENCES "min"."df_table"
       ON DELETE  RESTRICT,
			FOREIGN KEY pay_mode_ix (pay_mode_ix) 
			REFERENCES min.df_cgpost 
			ON DELETE  RESTRICT,
		FOREIGN KEY hguest_ix (hguest_ix) 
		REFERENCES min.tr_hguest 
		ON DELETE  RESTRICT,
		foreign key taxexm_ix(taxexm_ix) references min.df_taxexm
       );

create index tr_void_bill_i1 on min.tr_void_bill(bill_date);

 
CREATE TABLE "min"."tr_void_bill_detl"
                      ("bill_detl_ix" numeric(18,0) NOT NULL ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "bill_item_slno" numeric(18,0) NOT NULL ,
                     "item_ix" numeric(18,0)  ,
                     "item_qnty" numeric(9,2)  ,
                     "rate_ix" numeric(18,0)  ,
                     "item_rate" numeric(9,2)  ,
                     "item_amt" numeric(13,2)  ,
                     "disc_rate" numeric(5,2)  ,
                     "disc_amt" numeric(13,2)  ,
                     "stax_ix" numeric(18,0)  ,
                     "stax_rate" numeric(5,2)  ,
                     "stax_amt" numeric(13,2)  ,
                     "surch_rate" numeric(5,2)  ,
                     "surch_amt" numeric(13,2)  ,
                     "ltax_ix" numeric(18,0)  ,
                     "ltax_rate" numeric(5,2)  ,
                     "ltax_amt" numeric(13,2)  ,
                     "item_net_amt" numeric(13,2),
							comp_slno		numeric(5,0),
							cgtype_ix		numeric(18,0),
							kitchen_ix		numeric(18,0),
              PRIMARY KEY ("bill_detl_ix")
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_inv_item"
       ON DELETE  RESTRICT
       , FOREIGN KEY "item_rate_ix" ("rate_ix"
       ) REFERENCES "min"."df_item_rate"
       ON DELETE  RESTRICT
       , FOREIGN KEY "luxary_chrg_ix" ("ltax_ix"
       ) REFERENCES "min"."df_ltax"
       ON DELETE  RESTRICT
       , FOREIGN KEY "sales_tax_ix" ("stax_ix"
       ) REFERENCES "min"."df_stax"
       ON DELETE  RESTRICT,
		foreign key bill_ix(bill_ix) references min.tr_void_bill,
		foreign key kitchen_ix(kitchen_ix) references min.df_kitchen
);

CREATE TABLE min.tmp_consol_sale
        (session_id numeric(20,0) NOT NULL,
       heading varchar(100) ,
       descp varchar(100) ,
       prd varchar(100) ,
       pos varchar(3) ,
       ty varchar(3) ,
       pax numeric(20,0) ,
       gr_amt numeric(20,2) ,
       disc_amt numeric(20,2) ,
       stax_amt numeric(20,2) ,
       surch_amt numeric(20,2) ,
       itax_amt numeric(20,2) ,
       net_amt numeric(20,2) ,
       no_days numeric(9,0) );


create table min.df_subses
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	subses_ix 			numeric(18,0),
	session_ix			numeric(18,0) not null,
	sub_session_ix		numeric(18,0) not null,
	remarks 				varchar(250),
	primary key (subses_ix),
	foreign key (session_ix) references min.df_session( session_ix ),
	foreign key (sub_session_ix) references min.df_session( session_ix )
)
;
// note : no srl no. provided. if reqd, it should be present in df_session and not here

grant all on min.df_subses to min_user
;

create unique index df_subses_u1 on min.df_subses( session_ix, sub_session_ix )
;

create table min.df_subtbl
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	subtbl_ix 			numeric(18,0),
	table_ix				numeric(18,0) not null,
	sub_table_ix		numeric(18,0) not null,
	remarks 				varchar(250),
	primary key (subtbl_ix),
	foreign key (table_ix) references min.df_table( table_ix ),
	foreign key (sub_table_ix) references min.df_table( table_ix )
)
;

grant all on min.df_subtbl to min_user
;

create unique index df_subtbl_u1 on min.df_subtbl( table_ix, sub_table_ix )
;

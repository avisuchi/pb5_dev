
drop TABLE min.df_st ;
CREATE TABLE min.df_st 
( min_mid varchar(50) NULL,
  min_uid varchar(50) NOT NULL DEFAULT current user, 
  min_stat varchar(50) NULL,	
  st_ix numeric(18,0) NOT NULL,  
  st_title varchar(100) NULL,
  st_rate numeric(8,2) NULL,
  st_sc_rate numeric(8,2) NULL,
  st_decl_form_no varchar(50) NULL,
  st_catg varchar(50) NULL,
  prn_no  numeric(5,0) NULL,  
PRIMARY KEY (st_ix)
);
grant all on min.df_st to min_user ;

drop TABLE "min"."tr_purch_pymnt" ;

CREATE TABLE "min"."tr_purch_pymnt"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"purch_pymnt_ix"      		numeric(18,0) NOT NULL,
	"docno" 			varchar(20) NULL,
	"docdt" 			date NULL,
	"co_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"fa_inv_ix" 	numeric(18,0) NULL,
	"st_ac_ix" 		numeric(18,0) NULL,
	"value" 			numeric(12,2) NULL,
	"st_amt"   	   numeric(12,2) NULL,
	"other_adj"   	numeric(12,2) NULL,
	"bill_value"  	numeric(12,2) NULL,
	"narration"   	varchar(2000) NULL,
	"adj_id"      	numeric(18,0) NULL,
	"st_ix"   	   numeric(18,0) NULL,
	"ac_docno"    	varchar(20) NULL,
	"ac_docdt"    	date NULL,
	PRIMARY KEY ("purch_pymnt_ix")
);
grant all on "min"."tr_purch_pymnt" to min_user ;


drop TABLE "min"."tr_purch_pymnt_detl" ;
CREATE TABLE "min"."tr_purch_pymnt_detl"
(
	"purch_pymnt_detl_ix" numeric(18,0) NOT NULL,
	"purch_pymnt_ix"      numeric(18,0) NOT NULL,
	"slno"  			       numeric(5,0) NULL,
	"purch_ix"       		 numeric(18,0) NULL,
	"value" 					numeric(12,2) NULL,
	"doc_no"        		varchar(20) NULL,
	"doc_dt"        		date NULL,
	PRIMARY KEY ("purch_pymnt_detl_ix")
);
grant all on "min"."tr_purch_pymnt_detl" to min_user ;



ALTER TABLE "min"."tr_purch_pymnt"
	ADD FOREIGN KEY "ph_co_ix_fk" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_purch_pymnt"
	ADD FOREIGN KEY "ph_pb_ix_fk" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
;

ALTER TABLE "min"."tr_purch_pymnt"
	ADD FOREIGN KEY "ph_ac_ix_fk" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;
ALTER TABLE "min"."tr_purch_pymnt"
	ADD FOREIGN KEY "ph_st_ac_ix_fk" ("st_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."tr_purch_pymnt"
	ADD FOREIGN KEY "ph_st_ix_fk" ("st_ix") 
	REFERENCES "min"."df_st" ("st_ix")
;

CREATE INDEX "ph_docdt" ON "min"."tr_purch_pymnt"
(
	"docdt" ASC
)
;

ALTER TABLE "min"."tr_purch_pymnt_detl"
	ADD FOREIGN KEY "purch_pymnt_master_fk" ("purch_pymnt_ix") 
	REFERENCES "min"."tr_purch_pymnt" ("purch_pymnt_ix")
;

ALTER TABLE "min"."tr_purch_pymnt_detl"
	ADD FOREIGN KEY "pd_purch_pymnt_ix_fk" ("purch_ix") 
	REFERENCES "min"."tr_purch" ("purch_ix")
;

CREATE unique INDEX "pd_purch_ix" ON "min"."tr_purch_pymnt_detl"
(
	"purch_ix" ASC
)
;
commit work
;


commit work
;

w_df_st_1           pm  sql
w_tr_purch_pymnt_1  pm 

travel
w_daily_adv_tkt_bkg_maturity 
fa post d_tr_tkt_1_adv
w_daily_adv_tkt_bkg_maturity

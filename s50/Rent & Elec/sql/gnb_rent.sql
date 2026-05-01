drop view  "min"."vdf_rent_elec_bill_title"
;
drop table "min"."ti_elec_gen_detl"
;
drop table "min"."ti_elec_gen"
;
drop table "min"."ti_rent_gen"
;
drop TABLE "min"."df_rent_prd"
;
drop table "min"."tr_elec_mtr_read"
;
drop table "min"."df_elec_mtr"
;
drop table "min"."df_unit"
;
drop table "min"."df_co_rent_elec"
;
drop table "min"."df_premises_grp"
;

CREATE TABLE "min"."df_co_rent_elec"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rent_elec_co_ix"       	numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"elec_ac_ix"    		numeric(18,0) NULL,
	"co_prem_cd"    		varchar(50) NULL,
	"premises_address"      	varchar(200) NULL,
	"rent_comp_1_title"     	varchar(50) NULL,
	"rent_comp_1_hdg"       	varchar(30) NULL,
	"rent_comp_1_ac_ix"     	numeric(18,0) NULL,
	"rent_comp_2_title"     	varchar(50) NULL,
	"rent_comp_2_hdg"       	varchar(30) NULL,
	"rent_comp_2_ac_ix"     	numeric(18,0) NULL,
	"rent_comp_3_title"     	varchar(50) NULL,
	"rent_comp_3_hdg"       	varchar(30) NULL,
	"rent_comp_3_ac_ix"     	numeric(18,0) NULL,
	"rent_comp_4_title"     	varchar(50) NULL,
	"rent_comp_4_hdg"       	varchar(30) NULL,
	"rent_comp_4_ac_ix"     	numeric(18,0) NULL,
	"rent_comp_5_title"     	varchar(50) NULL,
	"rent_comp_5_hdg"       	varchar(30) NULL,
	"rent_comp_5_ac_ix"     	numeric(18,0) NULL,
	"memo_comp_1_title"     	varchar(50) NULL,
	"memo_comp_1_hdg"       	varchar(50) NULL,
	"memo_comp_2_title"     	varchar(50) NULL,
	"memo_comp_2_hdg"       	varchar(50) NULL,
	"title_copy_1"  		varchar(100) NULL,
	"title_copy_2"  		varchar(100) NULL,
	"title_copy_3"  		varchar(100) NULL,
	"title_copy_4"  		varchar(100) NULL,
	"premises_grp_ix"       	numeric(18,0) NULL,
	PRIMARY KEY ("rent_elec_co_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_co_rent_elec" TO "min_user"
;
CREATE TABLE "min"."df_unit"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"unit_ix"       		numeric(18,0) NOT NULL,
	"rent_elec_co_ix"       	numeric(18,0) NULL,
	"occu_rent_ac_ix"       	numeric(18,0) NULL,
	"occu_elec_ac_ix"       	numeric(18,0) NULL,
	"occupier_name" 		varchar(50) NULL,
	"unit_code"     		varchar(15) NOT NULL,
	"unit_address"  		varchar(200) NULL,
	"premises_no"   		varchar(200) NULL,
	"premises_area" 		numeric(8,2) NULL,
	"billing_address"       	varchar(200) NULL,
	"curr_rent_dt"  		date NULL,
	"revi_rent_dt"  		date NULL,
	"stop_bill"     		char(2) NULL,
	"revi_remarks"  		varchar(200) NULL,
	"rent_bill_no"  		varchar(20) NULL,
	"elec_bill_no"  		varchar(20) NULL,
	"bill_hdg"      		varchar(100) NULL,
	"bill_particulars"      	varchar(500) NULL,
	"bill_ftr"      		varchar(100) NULL,
	"rent_comp_1_rate"      	numeric(12,2) NULL,
	"rent_comp_1_title"     	varchar(50) NULL,
	"rent_comp_2_rate"      	numeric(12,2) NULL,
	"rent_comp_2_title"     	varchar(50) NULL,
	"rent_comp_3_rate"      	numeric(12,2) NULL,
	"rent_comp_3_title"     	varchar(50) NULL,
	"rent_comp_4_rate"      	numeric(12,2) NULL,
	"rent_comp_4_title"     	varchar(50) NULL,
	"rent_comp_5_rate"      	numeric(12,2) NULL,
	"rent_comp_5_title"     	varchar(50) NULL,
	"memo_comp_1_title"     	varchar(50) NULL,
	"memo_comp_2_title"     	varchar(50) NULL,
	PRIMARY KEY ("unit_ix")
)
;

ALTER TABLE "min"."df_unit" ADD UNIQUE ( "unit_code"
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_unit" TO "min_user"
;
CREATE TABLE "min"."df_elec_mtr"
(
	"slno"  			numeric(5,0) NULL,
	"elec_mtr_ix"   		numeric(18,0) NOT NULL,
	"unit_ix"       		numeric(18,0) NULL,
	"meter_no"      		varchar(15) NULL,
	"meter_rent"    		numeric(8,2) NULL,
	"defa_elec_rate"        	numeric(8,2) NULL,
	"print_pos"     		varchar(15) NULL,
	"max_mtr_read"  		numeric(18,0) NULL,
	"trans_loss_rate"       	numeric(12,2) NULL,
	"int_rate"      		numeric(12,2) NULL,
	"arrear_amt"    		numeric(8,2) NULL,
	"arrear_narr"   		varchar(500) NULL,
	PRIMARY KEY ("elec_mtr_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_elec_mtr" TO "min_user"
;
CREATE TABLE "min"."df_rent_prd"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"prd_ix"        		numeric(18,0) NOT NULL,
	"prd_title"     		varchar(50) NOT NULL,
	"prd_fr_dt"     		date NULL,
	"prd_to_dt"     		date NULL,
	"prd_no_days"   		numeric(5,2) NOT NULL,
	PRIMARY KEY ("prd_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_rent_prd" TO "min_user"
;
CREATE TABLE "min"."tr_elec_mtr_read"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"elec_mtr_read_ix"      	numeric(18,0) NOT NULL,
	"elec_mtr_ix"   		numeric(18,0) NULL,
	"prd_ix"        		numeric(18,0) NULL,
	"read_dt"       		date NULL,
	"prv_dt"        		date NULL,
	"unit_read"     		numeric(12,0) NULL,
	"prv_unit_read" 		numeric(12,0) NULL,
	"unit_diff"     		numeric(12,0) NULL,
	PRIMARY KEY ("elec_mtr_read_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_elec_mtr_read" TO "min_user"
;
CREATE TABLE "min"."ti_rent_gen"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"rent_gen_ix"   		numeric(18,0) NOT NULL,
	"prd_ix"        		numeric(18,0) NOT NULL,
	"rent_elec_co_ix"       	numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"unit_ix"       		numeric(18,0) NULL,
	"occu_rent_ac_ix"       	numeric(18,0) NULL,
	"rent_bill_no"  		varchar(20) NULL,
	"rent_bill_dt"  		date NULL,
	"comp_1_amt"    		numeric(12,2) NULL,
	"comp_2_amt"    		numeric(12,2) NULL,
	"comp_3_amt"    		numeric(12,2) NULL,
	"comp_4_amt"    		numeric(12,2) NULL,
	"comp_5_amt"    		numeric(12,2) NULL,
	"tot_amt"       		numeric(12,2) NULL,
	"rent_due_dt"   		date NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("rent_gen_ix")
)
;
CREATE TABLE "min"."ti_elec_gen"
(
	"min_uid"       		varchar(50) NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"elec_gen_ix"   		numeric(18,0) NOT NULL,
	"prd_ix"        		numeric(18,0) NOT NULL,
	"rent_elec_co_ix"       	numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"unit_ix"       		numeric(18,0) NULL,
	"occu_elec_ac_ix"       	numeric(18,0) NULL,
	"elec_bill_no"  		varchar(20) NULL,
	"elec_bill_dt"  		date NULL,
	"bill_due_dt"   		date NULL,
	"total_amt"     		numeric(12,2) NULL,
	"tot_meter_rent"        	numeric(12,2) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("elec_gen_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."ti_elec_gen" TO "min_user"
;
CREATE TABLE "min"."ti_elec_gen_detl"
(
	"elec_gen_detl_ix"      	numeric(18,0) NOT NULL,
	"elec_gen_ix"   		numeric(18,0) NOT NULL,
	"elec_mtr_ix"   		numeric(18,0) NULL,
	"elec_mtr_read_ix"      	numeric(18,0) NULL,
	"read_dt"       		date NULL,
	"prv_read_dt"   		date NULL,
	"unit_read"     		numeric(12,0) NULL,
	"prv_unit_read" 		numeric(12,0) NULL,
	"unit_diff"     		numeric(12,0) NULL,
	"meter_rent"    		numeric(8,2) NULL,
	"defa_elec_rate"        	numeric(8,2) NULL,
	"tot_elec_chrg" 		numeric(8,2) NULL,
	"elec_chrg"     		numeric(8,2) NULL,
	"trans_loss_rate"       	numeric(12,2) NULL,
	"int_rate"      		numeric(12,2) NULL,
	"arrear_amt"    		numeric(8,2) NULL,
	PRIMARY KEY ("elec_gen_detl_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."ti_elec_gen_detl" TO "min_user"
;
CREATE TABLE "min"."df_premises_grp"
(
	"min_uid"       		varchar(50) NULL,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"premises_grp_ix"       	numeric(18,0) NOT NULL,
	"premises_grp_cd"       	varchar(50) NULL,
	"premises_grp_title"    	varchar(50) NULL,
	"premises_grp_add"      	varchar(100) NULL,
	PRIMARY KEY ("premises_grp_ix")
)
;
CREATE TABLE "min"."df_co_group"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"co_group_ix"   		numeric(18,0) NOT NULL,
	"co_group_cd"   		varchar(20) NULL,
	"co_group_title"        	varchar(100) NULL,
	"notes" 			varchar(200) NULL,
	PRIMARY KEY ("co_group_ix")
)
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_co_group" TO "min_user"
;


ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_51_DF_CO_El" ("elec_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_1_DF_CO_El" ("rent_comp_1_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_2_DF_CO_El" ("rent_comp_2_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_3_DF_CO_El" ("rent_comp_3_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_4_DF_CO_El" ("rent_comp_4_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_5_DF_CO_El" ("rent_comp_5_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_co_rent_elec"
	ADD FOREIGN KEY "FK_DF_PREMI_CO_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."df_unit"
	ADD FOREIGN KEY "FK_DF_PREMI_rent_elec_co" ("rent_elec_co_ix") 
	REFERENCES "min"."df_co_rent_elec" ("rent_elec_co_ix")
;

ALTER TABLE "min"."df_elec_mtr"
	ADD FOREIGN KEY "FK_DF_ELECT_FK_PREMIS_DF_PREMI" ("unit_ix") 
	REFERENCES "min"."df_unit" ("unit_ix")
;

ALTER TABLE "min"."tr_elec_mtr_read"
	ADD FOREIGN KEY "tr_elecmtr_read_f1" ("elec_mtr_ix") 
	REFERENCES "min"."df_elec_mtr" ("elec_mtr_ix")
;


ALTER TABLE "min"."tr_elec_mtr_read"
	ADD FOREIGN KEY "tr_elecmtr_read_f2" ("prd_ix") 
	REFERENCES "min"."df_rent_prd" ("prd_ix")
;
alTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "ti_rent_gen_f3" ("rent_elec_co_ix") 
	REFERENCES "min"."df_co_rent_elec" ("rent_elec_co_ix")
;

ALTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "ti_rent_gen_f1" ("prd_ix") 
	REFERENCES "min"."df_rent_prd" ("prd_ix")
;

ALTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "ti_rent_gen_f2" ("occu_rent_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "ti_rent_gen_f4" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "ti_rent_gen_f5" ("unit_ix") 
	REFERENCES "min"."df_unit" ("unit_ix")
;

ALTER TABLE "min"."ti_rent_gen"
	ADD FOREIGN KEY "acyear_fk" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

CREATE UNIQUE INDEX "rent_bill_no" ON "min"."ti_rent_gen"
(
	"rent_bill_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "ti_elec_gen_f3" ("rent_elec_co_ix") 
	REFERENCES "min"."df_co_rent_elec" ("rent_elec_co_ix")
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "ti_elec_gen_f1" ("prd_ix") 
	REFERENCES "min"."df_rent_prd" ("prd_ix")
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "ti_elec_gen_f2" ("occu_elec_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "ti_elec_gen_f4" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "ti_elec_gen_f5" ("unit_ix") 
	REFERENCES "min"."df_unit" ("unit_ix")
;

ALTER TABLE "min"."ti_elec_gen"
	ADD FOREIGN KEY "acyear_fk" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
;

CREATE UNIQUE INDEX "elec_bill_no" ON "min"."ti_elec_gen"
(
	"elec_bill_no" ASC,
	"acyear_ix" ASC
)
;

ALTER TABLE "min"."ti_elec_gen_detl"
	ADD FOREIGN KEY "elec_gen_detl_fk1" ("elec_mtr_ix") 
	REFERENCES "min"."df_elec_mtr" ("elec_mtr_ix")
;

ALTER TABLE "min"."ti_elec_gen_detl"
	ADD FOREIGN KEY "elec_gen_detl_fk2" ("elec_mtr_read_ix") 
	REFERENCES "min"."tr_elec_mtr_read" ("elec_mtr_read_ix")
;

ALTER TABLE "min"."ti_elec_gen_detl"
	ADD FOREIGN KEY "elec_gen_detl_fk3" ("elec_gen_ix") 
	REFERENCES "min"."ti_elec_gen" ("elec_gen_ix")
;


create view 
  /* =============================================================== */
  /* View : min.vdf_rent_elec_bill_title                             */
  /* =============================================================== */
  min.vdf_rent_elec_bill_title(prem_ix,
  slno,
  title_copy) as
  select rent_elec_co_ix,1,title_copy_1 from
    min.df_co_rent_elec where
    title_copy_1 is not null
    and title_copy_1<>'' union all
  select rent_elec_co_ix,2,title_copy_2 from
    min.df_co_rent_elec where
    title_copy_2 is not null
    and title_copy_2<>'' union all
  select rent_elec_co_ix,3,title_copy_3 from
    min.df_co_rent_elec where
    title_copy_3 is not null
    and title_copy_3<>'' union all
  select rent_elec_co_ix,4,title_copy_4 from
    min.df_co_rent_elec where
    title_copy_4 is not null
    and title_copy_4<>''
;
GRANT SELECT, INSERT, DELETE, UPDATE ON "min"."vdf_rent_elec_bill_title" TO "min_user"
;
commit work
;

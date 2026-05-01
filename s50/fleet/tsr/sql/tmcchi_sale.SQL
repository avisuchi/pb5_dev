
drop Table "min"."tr_slip_temp";


CREATE TABLE "min"."tr_slip_temp"
(
	"slip_ix"       		numeric(18,0) NOT NULL,
	"slip_no"       		varchar(18) NOT NULL,
	"slip_date"     		date NOT NULL,
	"vehicle_no"    		varchar(50) NOT NULL,
	"vehicle_ix"    		numeric(18,0) NOT NULL,
	"ac_name"        		varchar(200) NOT NULL,
	"ac_ix"	        		numeric(18,0) NOT NULL,
	"item_code"     		varchar(15) NOT NULL,
	"item_ix"	     		numeric(18,0) NOT NULL,
	"nw_ton"        		numeric(18,4) NOT NULL,
	"rt_per_ton"    		numeric(18,4) NOT NULL,
	"dis_amt"       		numeric(18,4) NOT NULL,
	"file_loc" 				numeric(2) NOT NULL,	     
	"create_dt"     		datetime NOT NULL,
	PRIMARY KEY ("slip_ix")
);
//
CREATE UNIQUE INDEX "slip_no_dt"
        ON "min"."tr_slip_temp"
        ("slip_no","slip_date" );


--
-- This command file reloads a database that was unloaded using "dbunload".
--
-- (version:  6.0.3.2747)
--

SET OPTION Statistics          = 3
go
SET OPTION Date_order          = 'YMD'
go
SET OPTION describe_java_format= 'binary'
go


-------------------------------------------------
--   Create tables
-------------------------------------------------

CREATE TABLE "min"."tr_sale_detl"
(
	"sale_ix"       		numeric(18,0) NOT NULL,
	"sale_detl_ix"  		numeric(18,0) NOT NULL,
	"item_ix"       		numeric(18,0) NOT NULL,
	"qnty"  			numeric(12,4) NOT NULL,
	"rate"  			numeric(12,2) NOT NULL,
	"value" 			numeric(12,2) NOT NULL,
	"narration"     		varchar(25) NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"itld_ix"       		numeric(18,0) NOT NULL,
	"p_yn"  			numeric(1,0) NULL,
	"tax_per"       		numeric(8,2) NULL,
	"tax_title"     		varchar(50) NULL,
	"disc_amt"      		numeric(10,2) NULL,
	"net_amt"       		numeric(10,2) NULL,
	"disc_per"      		numeric(10,2) NULL,
	"tax_amt"       		numeric(10,2) NULL,
	"discount_per"  		numeric(8,2) NULL,
	"discount_amt"  		numeric(8,2) NULL,
	PRIMARY KEY ("sale_detl_ix")
)
go
setuser "DBA" 
go
setuser "mindba" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_sale_detl" TO "min_user"
go
setuser "DBA" 
go
CREATE TABLE "min"."tr_sale"
(
	"min_uid"       		varchar(50) NOT NULL,
	"timestamp"     		timestamp NULL DEFAULT timestamp,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"sale_ix"       		numeric(18,0) NOT NULL,
	"docno" 			varchar(15) NOT NULL,
	"docdt" 			date NOT NULL,
	"site_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"fa_inv_ix"     		numeric(18,0) NOT NULL,
	"value" 			numeric(12,2) NOT NULL,
	"other_adj"     		numeric(12,2) NOT NULL,
	"bill_value"    		numeric(12,2) NOT NULL,
	"narration"     		varchar(2000) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"cust_ix"       		numeric(18,0) NULL,
	"points"        		decimal(8,2) NULL,
	"adj_per"       		numeric(10,2) NULL,
	"adj_amt"       		numeric(10,2) NULL,
	"dely_dt"       		date NULL,
	"server_ix"     		numeric(18,0) NULL,
	"vehicle_ix"    		numeric(18,0) NULL,
	PRIMARY KEY ("sale_ix")
)
go
setuser "DBA" 
go
setuser "mindba" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."tr_sale" TO "min_user"
go
setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------


ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "sale_ix" ("sale_ix") 
	REFERENCES "min"."tr_sale" ("sale_ix")
go

ALTER TABLE "min"."tr_sale_detl"
	ADD FOREIGN KEY "item_ix" ("item_ix") 
	REFERENCES "min"."df_item" ("item_ix")
go

CREATE INDEX "item_ix" ON "min"."tr_sale_detl"
(
	"item_ix" ASC
)
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "pb_ix" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
go

ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "ac_ix" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go



ALTER TABLE "min"."tr_sale"
	ADD FOREIGN KEY "df_vehicle" ("vehicle_ix") 
	REFERENCES "min"."df_vehicle" ("vehicle_ix")
go

CREATE INDEX "tr_sale_I1" ON "min"."tr_sale"
(
	"docdt" ASC
)
go
commit work
go


-------------------------------------------------
--   Create triggers
-------------------------------------------------

commit work
go



--
-- This command file reloads a database that was unloaded using "dbunload".
--
-- (version:  6.0.3.2747)
--

SET OPTION Statistics          = 3
go
SET OPTION Date_order          = 'YMD'
go
SET OPTION describe_java_format= 'binary'
go


-------------------------------------------------
--   Create tables
-------------------------------------------------

CREATE TABLE "min"."df_stax"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"stax_ix"       		numeric(18,0) NOT NULL,
	"stax_cd"       		varchar(15) NOT NULL,
	"stax_title"    		varchar(50) NULL,
	"stax_rate"     		numeric(5,2) NULL,
	"surch_rate"    		numeric(5,2) NULL,
	"notes" 			varchar(500) NULL,
	"gst_catg"      		varchar(20) NULL,
	"calc_on"       		varchar(10) NULL,
	"sgst_rt"       		numeric(10,2) NULL,
	"sgst_in_ac_ix" 		numeric(18,0) NULL,
	"sgst_out_ac_ix"        	numeric(18,0) NULL,
	"cgst_rt"       		numeric(10,2) NULL,
	"cgst_in_ac_ix" 		numeric(18,0) NULL,
	"cgst_out_ac_ix"        	numeric(18,0) NULL,
	"igst_rt"       		numeric(10,2) NULL,
	"igst_in_ac_ix" 		numeric(18,0) NULL,
	"igst_out_ac_ix"        	numeric(18,0) NULL,
	"ugst_rt"       		numeric(10,2) NULL,
	"ugst_in_ac_ix" 		numeric(18,0) NULL,
	"ugst_out_ac_ix"        	numeric(18,0) NULL,
	PRIMARY KEY ("stax_ix")
)
go

ALTER TABLE "min"."df_stax" ADD UNIQUE ( "stax_cd"
)
go
setuser "DBA" 
go
setuser "mindba" 
go
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_stax" TO "min_user"
go
setuser "DBA" 
go
commit work
go


-------------------------------------------------
--   Add foreign key definitions
-------------------------------------------------


ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "sgst_in_ac_ix" ("sgst_in_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "sgst_out_ac_ix" ("sgst_out_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "cgst_in_ac_ix" ("cgst_in_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "cgst_out_ac_ix" ("cgst_out_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "igst_in_ac_ix" ("igst_in_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "igst_out_ac_ix" ("igst_out_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "ugst_in_ac_ix" ("ugst_in_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go

ALTER TABLE "min"."df_stax"
	ADD FOREIGN KEY "ugst_out_ac_ix" ("ugst_out_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
go
commit work
go


-------------------------------------------------
--   Create triggers
-------------------------------------------------

commit work
go



drop view	min.vdf_item	;

create view	min.vdf_item
(item_cd,item_title,item_ix,hsnsac_ix)as
(	

  SELECT item_cd,   
         item_title,   
        	item_ix,
			hsnsac_ix  
    FROM min.df_item 

);

grant all on min.vdf_item to min_user ;


truncate table min.tr_slip_temp;
truncate table min.tr_sale_detl;
truncate table min.tr_sale;
truncate table min.tr_gst_detl;

delete from min.tr_fa_detl
from  min.tr_fa_detl fd,min.tr_fa f
where fd.fa_ix = f.fa_ix
and f.min_mid = 'd_tr_sale_1'
;

delete from min.tr_fa
where min_mid = 'd_tr_sale_1'
;

delete from min.ti_itld
where min_mid = 'd_tr_sale_1'
;

commit ;

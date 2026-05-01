//w_df_state_1,w_df_gst_1,w_df_hsnsac_1,wf_df_st_1
//nature_of_service,sac_code

drop table min.df_state
;
create table min.df_state
(	min_uid 			varchar(50)DEFAULT current user,
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	state_ix			numeric(18,0),
	state_cd			varchar(20)not null,
	state_title		varchar(50)not null,
	gst_cd			varchar(20)not null,
	narr				varchar(100),
	primary key (state_ix)
);

grant  all on min.df_state to min_user
;





alter table min.df_co add (gst_no	varchar(20));
alter table min.df_co add (state_ix	numeric(18,0));
alter table min.df_co add foreign key ( state_ix ) 
			references min.df_state( state_ix );

alter table min.df_consignee add(pan_no varchar(10),gst_no varchar(16));


CREATE TABLE "min"."df_st"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"st_ix" 			numeric(18,0) NOT NULL,
	"prn_no"        		numeric(1,0) NOT NULL,
	"st_title"      		varchar(50) NOT NULL,
	"st_rate"       		numeric(10,2) NULL,
	"st_sc_rate"    		numeric(10,2) NULL,
	"st_catg"       		varchar(15) NULL,
	"st_decl_form_no"       	varchar(50) NULL,
	"oth_st_rate"   		numeric(10,2) NULL,
	"tax1_title"    		varchar(100) NULL,
	"tax2_title"    		varchar(100) NULL,
	"tax3_title"    		varchar(100) NULL,
	"tax1_amt"      		numeric(10,2) NULL,
	"tax2_amt"      		numeric(10,2) NULL,
	"tax3_amt"      		numeric(10,2) NULL,
	"tax1_ac_ix"    		numeric(18,0) NULL,
	"tax2_ac_ix"    		numeric(18,0) NULL,
	"tax3_ac_ix"    		numeric(18,0) NULL,
	"gst_catg"      		varchar(20) NULL,
	"calc_on"       		varchar(10) NULL,
	"tax4_amt"      		numeric(10,2) NULL,
	"tax4_title"    		varchar(100) NULL,
	"tax4_ac_ix"    		numeric(18,0) NULL,
	"notes" 			varchar(200) NULL,
	PRIMARY KEY ("st_ix")
)
;

ALTER TABLE "min"."df_st" ADD UNIQUE ( "st_title"
)


alter table min.tr_cons add(st_ix numeric(18,0) ,
									cgst_rate		numeric(10,2) ,	
										igst_rate		numeric(10,2) ,
										sgst_rate		numeric(10,2) ,
										cgst_amt			numeric(10,2) ,	
										igst_amt			numeric(10,2) ,
										sgst_amt			numeric(10,2) );
							

alter table	 min.tr_cons
	add foreign key fk_st_ix (st_ix)	
		references min.df_st (st_ix)			
			on delete restrict	;


update min.tr_cons 
set cgst_rate	= 0 ,
	igst_rate		= 0 ,
	sgst_rate		= 0 ,

	cgst_amt		= 0 ,
	igst_amt			= 0 ,
	sgst_amt			= 0 ;
commit ;
;
setuser "DBA" 
;
setuser "mindba" 
;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER, REFERENCES ON "min"."df_st" TO "min_user"
;
setuser "DBA" 
;
commit work
;

ALTER TABLE "min"."df_st"
	ADD FOREIGN KEY "df_ac" ("tax1_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_st"
	ADD FOREIGN KEY "df_ac001" ("tax2_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_st"
	ADD FOREIGN KEY "df_ac002" ("tax3_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_st"
	ADD FOREIGN KEY "tax4_ac_ix" ("tax4_ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;
commit work
;

alter table min.tr_cons add(direct_stock char(1));

// 040818
alter table min.tr_cons add(tran_no char(16));

alter table min.xf_tbill add(tran_no char(16),
										cgst_amt			numeric(10,2) ,	
										igst_amt			numeric(10,2) ,
										sgst_amt			numeric(10,2));

update min.xf_tbill 
set

	cgst_amt		= 0 ,
	igst_amt			= 0 ,
	sgst_amt			= 0 ;
commit ;

alter table min.df_ac add (gst_no	varchar(20),
aadhar_no varchar(20));

alter table min.df_ac add (state_ix	numeric(18,0));
alter table min.df_ac add foreign key ( state_ix ) 
			references min.df_state( state_ix );

alter table min.tr_purch add(gst_amt		numeric(10,2) );
alter table min.tr_purch_detl add(cgst_rate		numeric(10,2) ,	
											igst_rate		numeric(10,2) ,
											sgst_rate		numeric(10,2) ,
											cgst_amt			numeric(10,2) ,
											igst_amt			numeric(10,2) ,
											sgst_amt			numeric(10,2) );
	

update  min.tr_purch 
set gst_amt = 0 
where gst_amt is null;

update  min.tr_purch_detl 
set igst_rate = 0,
sgst_rate = 0,
cgst_rate = 0, 
igst_amt = 0,
sgst_amt = 0,
cgst_amt = 0
where sgst_rate is null
  ;
	commit ;

alter table min.tr_purch add(vehicle_ix numeric(18,0));
alter table min.tr_purch add foreign key ( vehicle_ix ) 
			references min.df_vehicle( vehicle_ix );



/// 05092018

alter table min.xf_tbill modify	 cgst_amt			varchar(25) null;
alter table min.xf_tbill modify		igst_amt			varchar(25) null;
alter table min.xf_tbill modify		sgst_amt			varchar(25) null ;


alter table min.tr_cons add(gst_inv_no char(20),
									 gst_inv_dt date,
									 tisco_gross_amt numeric(12,2));

alter table min.tr_cons add(tisco_sgst_amt numeric(12,2),
									 tisco_cgst_amt numeric(12,2));
alter table min.xf_tbill add (gst_inv_no char(20),
									 gst_inv_dt char(10));
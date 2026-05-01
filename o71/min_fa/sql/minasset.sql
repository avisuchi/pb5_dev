//drop table min.tr_asset_addcost;
//drop table min.tr_asset_depr_detl;
//drop table min.tr_asset_depr;
//drop table min.df_asset;
//drop table min.df_asset_gr;
//drop table min.df_location;
//drop table min.df_acyear ;

CREATE TABLE min.df_acyear
	(acyear_ix number(18,0) constraint df_acyear_PK primary key ,
	short_yr varchar2(50) NOT NULL ,
	long_yr varchar2(50)  ,
	from_dt date  ,
	to_dt date,
	acyr_closed_yn		varchar2(3));
 
CREATE UNIQUE INDEX "df_acyear_short_yr" 
        ON "MIN"."DF_ACYEAR"("SHORT_YR");
 
GRANT ALL ON min.df_acyear TO min_user ;

CREATE TABLE min.df_location
	(location_ix number(18,0) constraint df_location_PK primary key ,
	location_cd varchar2(50) ,
	location    varchar2(50) NOT NULL );
 
GRANT ALL ON min.df_location TO min_user ;


create table min.df_asset_gr
( min_uid    		number        default UID,  
  min_mid    		varchar2(50),
  min_stat   		varchar2(50),
  asset_gr_ix  	number(18,0)  constraint df_asset_gr_PK primary key,
  asset_gr_cd  	char(15)     ,
  asset_gr_title 	varchar2(50)  not null,
  asset_gr_title_it	varchar2(50) ,
  depr_method		varchar2(10),
  ca_depr_rt 		number(6,2),
  it_depr_rt  		number(6,2),  
  notes      		varchar2(500)
)
;
grant all on min.df_asset_gr to min_user
;

create table min.df_asset
( min_uid    		number        default UID,  
  min_mid    		varchar2(50),
  min_stat   		varchar2(50),
  asset_ix  		number(18,0)  constraint df_asset_PK primary key,
  asset_gr_ix  	number(18,0)   constraint df_asset_F1 
                                references min.df_asset_gr( asset_gr_ix ),  
  co_ix				number(18,0)  not null constraint df_asset_F3 
                                references min.df_co( co_ix ),
  acyear_ix			number(18,0)  not null constraint df_asset_F4
                                references min.df_acyear( acyear_ix ),
  asset_desc 			varchar2(100)  not null,
  inv_no					varchar2(50),
  inv_dt					date not null,
  manufacturer    	varchar2(50),
  supplier    			varchar2(50),
  purch_dt				date,
  instal_dt				date,
  curr_ins_policy_no     varchar2(50),
  prev_ins_policy_no     varchar2(50),
  guarentee	    		varchar2(50),
  drive					varchar2(50),
  hp						varchar2(50),
  new					   varchar2(10),
  inv_amt				number(18,2),
  freight_amt		number(10,2), 
  insurance_amt  	number(10,2), 
  st_amt		number(10,2),
  oct_amt		number(10,2),
  custom_amt  		number(10,2),
  instal_amt 	number(10,2), 
  oth_amt 				number(10,2), 
  total_amt				number(18,2), 
  location_ix				constraint df_asset_F5
                                	references min.df_location( location_ix ), 
  sale_dt				date,
  sale_amt				number(18,2),
  disposal_reason		varchar2(500),
  in_stock				varchar2(10),
  notes     			varchar2(500)
)
;
grant all on min.df_asset to min_user
;

create table min.tr_asset_depr
( min_uid    		number        default UID, 
  min_mid    		varchar2(50),
  min_stat   		varchar2(50),
  depr_ix  			number(18,0)  constraint tr_asset_depr_PK primary key,  
  co_ix				number(18,0)  not null constraint tr_asset_depr_F2 
                                references min.df_co( co_ix ),
  acyear_ix			number(18,0)  not null constraint tr_asset_depr_F3
                                references min.df_acyear( acyear_ix ),  
  asset_gr_ix		number(18,0)  constraint tr_asset_depr_F4
                                references min.df_asset_gr( asset_gr_ix ),
  ref_no				varchar2(30) ,
  ref_dt				date not null,
  ca_tot_depr_amt	number(18,2),
  it_tot_depr_amt  number(18,2),
  narration			varchar2(200)
)
;
grant all on min.tr_asset_depr to min_user
;
create table min.tr_asset_depr_detl
( 
  depr_detl_ix  number(18,0)  constraint tr_asset_depr_detl_PK primary key,
  depr_ix  		number(18,0)  not null constraint tr_asset_depr_detl_F1 
                                references min.tr_asset_depr( depr_ix ),
  slno			number(10,0),
  asset_ix  	number(18,0)  not null constraint tr_asset_depr_detl_F2 
                                references min.df_asset( asset_ix ),
  last_gen_dt		date,
  gen_dt				date	not null,
  ca_op_value		number(18,2),  
  ca_depr_rt		number(6,2),
  ca_depr_amt		number(18,2),
  ca_clos_value	number(18,2),
  it_op_value		number(18,2),
  it_depr_rt			number(6,2),
  it_depr_amt		number(18,2),	    
  it_clos_value	number(18,2),
  narration			varchar2(100)
)
;
grant all on min.tr_asset_depr_detl to min_user
;

create table min.tr_asset_addcost
( 
  addcost_ix		number(18,0) constraint tr_asset_addcost_PK primary key,  
  asset_ix			number(18,0)  constraint tr_asset_addcost_F4
                                references min.df_asset( asset_ix ),
  ref_no				varchar2(30) ,
  ref_dt				date not null,
  add_amt			number(18,2),
  narration			varchar2(200)
)
;
grant all on min.tr_asset_addcost to min_user
;


//Vehile Marketing Module-------------

//drop table min.df_mcust_prospect

//drop table min.tr_mcust_flt_req_detl

//drop table in.df_vh_must

//drop table min.df_fleet_mf


create table min.df_prospect
( min_uid    				varchar(50) 	default current user,
  min_udt    				date          	DEFAULT current date,
  min_mid    				varchar(50),
  min_stat   				varchar(50),
  prospect_ix				numeric(18,0) primary key,
  prospect_cd           varchar(20),
  prospect_title			varchar(20),
  weeks						numeric(5)
)
;

grant all on min.df_prospect to min_user
;


create table min.tr_mcust
( min_uid    			varchar(50) 	default current user,
  min_udt    			date          	DEFAULT current date,
  min_mid    			varchar(50),
  min_stat   			varchar(50),
  mcust_ix				numeric(18,0) primary key ,
  mcust_name			varchar(50)   ,
  mcust_address 		varchar(200),
  visit_date			date,
  mcust_type			varchar(30),
  co_ix					numeric(18,0)
							references min.df_co(co_ix),
  finc_ix				numeric(18,0)
							references min.df_gnb_finc(finc_ix),
  appl_detl				varchar(50),
  notes					varchar(200),
  call_type				varchar(20),
  prospect_ix			numeric(18,0)
							references min.df_prospect(prospect_ix),
  discussion			varchar(200),
  salsex_ix				numeric(18,0)
							references min.df_gnb_salsex(salsex_ix),
  next_date				date,
  area_code				varchar(15),
  link_mcust_ix 		numeric(18,0),
  area_ix 				numeric(18,0) 
					   	references min.df_gnb_area(area_ix),
  contact_person		varchar(50),
  phone_no				varchar(30),
  direct_no				varchar(30)
)
;

grant all on min.tr_mcust to min_user
;

create index link_mcust_ix_I1 on min.tr_mcust( link_mcust_ix );

//change mf_ix to fleet_mf_ix
create table min.tr_mcust_fleet
(
  mcust_fleet_ix 			numeric(18,0) primary key,
  mcust_ix              numeric(18,0)
								references min.tr_mcust(mcust_ix),
  mf_ix						numeric(18,0)
								references min.df_gnb_mf(mf_ix),
  model_ix					numeric(18,0)
								references min.df_gnb_model(model_ix),
  qnty						numeric(18,0),
  slno						numeric(18,0),
  fleet_mf_ix				numeric(18,0)
								references min.df_fleet_mf(fleet_mf_ix),
  expected_date			date,
  reqd_yn					char(1)
)
;

grant all on min.tr_fleet to min_user
;


create table min.df_fleet_mf
( min_uid    				varchar(50) 	default current user,
  min_udt    				date          	DEFAULT current date,
  min_mid    				varchar(50),
  min_stat   				varchar(50),
  fleet_mf_ix				numeric(18,0) primary key,
  fleet_mf_cd				varchar(20),
  mf_ix						numeric(18,0)
								references min.df_gnb_mf(mf_ix),
  position					numeric(10),
  reqd_yn					char(1)		
)
;

grant all on min.df_fleet_mf to min_user
;

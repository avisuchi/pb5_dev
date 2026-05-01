-- done all sites

alter table min.r$_debtors_analysis
add (	ref_no		varchar(200),
		ref_amt		number(12,2));	

alter table min.tr_gnb_v_vhbl
add doc_type_2	char(1);

create table df_gnb_jobtype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  jobtype_ix    number(18,0)	constraint df_gnb_jobtype_PK primary key,
  jobtype_cd    char(10)    	constraint df_gnb_jobtype_cd_upper_case 
                           	check( jobtype_cd = upper( jobtype_cd ) )
										constraint df_gnb_jobtype_U1 unique,
  jobtype_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_jobtype to min_user
;

create table df_gnb_custtype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  custtype_ix    number(18,0)	constraint df_gnb_custtype_PK primary key,
  custtype_cd    char(50)    	check( custtype_cd =  custtype_cd  )
										constraint df_gnb_custtype_U1 unique,
  custtype_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_custtype to min_user
;

create table df_gnb_vehitype
( min_uid    	number(18,0) 	default UID,
  min_udt    	date       		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  vehitype_ix    number(18,0)	constraint df_gnb_vehitype_PK primary key,
  vehitype_cd    char(10)    	constraint df_gnb_vehitype_cd_upper_case 
                           	check( vehitype_cd = upper( vehitype_cd ) )
										constraint df_gnb_vehitype_U1 unique,
  vehitype_title varchar2(50),
  notes			varchar2(250)
)	
;
grant all on df_gnb_vehitype to min_user
;

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',501,'MDV','MDV');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',502,'LCV/ICV','LCV/ICV');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',503,'HGP','HGP');

insert into min.df_gnb_vehitype
(min_mid,vehitype_ix,vehitype_cd,vehitype_title) 
values 
('d_df_gnb_vehitype_1',504,'JEEP','JEEP');


insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',505,'STU','STU');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',506,'Private','Private');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',507,'Project','Project');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',508,'MARSHALL CORPN. LTD','MARSHALL CORPN. LTD');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',509,'PSV1/30','PSV1/30');

insert into min.df_gnb_custtype
(min_mid,custtype_ix,custtype_cd,custtype_title) 
values 
('d_df_gnb_custtype_1',510,'SENBO ENGG. LTD','SENBO ENGG. LTD');


insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',511,'R','Repair');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',512,'W','Warranty');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',513,'P','PDI');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',514,'1','1st Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',515,'2','2nd Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',516,'3','3rd Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',517,'4','4th Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',518,'5','5th Free Srv');

insert into min.df_gnb_jobtype
(min_mid,jobtype_ix,jobtype_cd,jobtype_title) 
values 
('d_df_gnb_jobtype_1',519,'6','6th Free Srv');

commit ;
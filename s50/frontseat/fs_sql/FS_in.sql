
alter table min.df_item add
(mf_ix			numeric(18,0)	
										references min.df_gnb_mf( mf_ix ), 
 location		varchar(50),
 model			varchar(50),
 location_2		varchar(50),
 location_3		varchar(50),
 location_4		varchar(50),
 location_5		varchar(50),
 alt_item_cd	varchar(50)
)
;

create unique index df_item_gnb_U1 on min.df_item( item_cd )
;

create index ti_itld_gnb_I1 on min.ti_itld(item_ix)
;

create index ti_itld_gnb_I2 on min.ti_itld(itld_dt)
;

alter table min.df_godown add
( location_colno		numeric(2,0),
 dept_ix 				numeric(18,0) 	
							references min.df_dept( dept_ix ) 
);


//drop table 	min.df_godown_item_loca ;

create table min.df_godown_item_loca 
( 	min_uid    varchar(50)   default current user,
  	min_udt    date          default current date,
 	min_mid    varchar(50),
  	min_stat   varchar(50),
	item_loca_ix	numeric(18,0) primary key,
	Item_ix			numeric(18,0) references min.df_item( item_ix ),
 	godown_ix 		numeric(18,0) 	
						references min.df_godown( godown_ix ) ,
	location			varchar(100)
);

grant all on  min.df_godown_item_loca to min_user;

alter table min.ti_itld add(ref_itld_ix numeric(18,0) );
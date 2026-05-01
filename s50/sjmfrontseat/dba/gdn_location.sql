drop table 	min.df_godown_item_loca ;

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


drop table 	min.df_godown_item_loca_hdr ;

create table min.df_godown_item_loca_hdr 
(  min_uid    varchar(50)   default current user,
  	min_udt    date          default current date,
 	min_mid    varchar(50),
  	min_stat   varchar(50),
	item_loca_hdr_ix	numeric(18,0) primary key,
	godown_ix 		numeric(18,0) 	
						references min.df_godown( godown_ix ) 
	);

grant all on  min.df_godown_item_loca_hdr to min_user;

alter table min.df_godown_item_loca add(item_loca_hdr_ix numeric(18,0)
													references min.df_godown_item_loca_hdr( item_loca_hdr_ix) );


create unique index df_godown_item_loca on min.df_godown_item_loca(item_ix,godown_ix)
; 

truncate table min.df_godown_item_loca_hdr ;
truncate table min.df_godown_item_loca ;

Add the Table In publication



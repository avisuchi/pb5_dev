//consignor Info.

drop table	min.df_consignor	;

create table min.df_consignor
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	consignor_ix   			numeric(18,0)	not null								,
	consignor_cd   			varchar(20) 											,
	consignor_title			varchar(100)											,
	consignor_gst 		varchar(20)										,
	notes					varchar(500) 											,
	primary key ( consignor_ix )																
);

grant all on min.df_consignor to min_user ;


//consignor Info.

drop table	min.df_consignee	;

create table min.df_consignee
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	consignee_ix   			numeric(18,0)	not null								,
	consignee_cd   			varchar(20) 											,
	consignee_title			varchar(100)											,
	consignee_gst 		varchar(20)										,
	notes					varchar(500) 											,
	primary key ( consignee_ix )																
);

grant all on min.df_consignee to min_user ;


alter table min.tr_cons add (FOREIGN KEY consignor_ix(consignor_ix) REFERENCES min.df_consignor ON DELETE  RESTRICT) ;
alter table min.tr_cons add (FOREIGN KEY consignee_ix(consignee_ix) REFERENCES min.df_consignee ON DELETE  RESTRICT) ;


//w_df_consignee_1 , w_df_consignor_1